suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(tidyr)
  library(stringr)
})

dir.create("pilot_q1/analysis_ready", recursive = TRUE, showWarnings = FALSE)

raw <- readr::read_csv("pilot_q1/eurostat_mobs02.csv", show_col_types = FALSE, progress = FALSE, name_repair = "minimal")
aggregate_codes <- c("EU", "EA", "FZ")

x <- raw %>%
  filter(
    TIME_PERIOD >= 2013, TIME_PERIOD <= 2024,
    unit == "NR", sex == "T", isced11 == "ED5-8",
    str_detect(geo, "^[A-Z]{2}$"), str_detect(partner, "^[A-Z]{2}$"),
    !(geo %in% aggregate_codes), !(partner %in% aggregate_codes)
  ) %>%
  transmute(
    destination = geo,
    origin = partner,
    year = as.integer(TIME_PERIOD),
    value = as.numeric(OBS_VALUE),
    obs_flag = ifelse(is.na(OBS_FLAG) | OBS_FLAG == "", "[blank]", OBS_FLAG)
  )

primary <- readr::read_csv("pilot_q1/analysis_ready/primary_destinations.csv", show_col_types = FALSE)
primary_dest <- primary$destination
n_origins <- n_distinct(x$origin)

completeness <- x %>%
  group_by(destination, year) %>%
  summarise(completeness = sum(!is.na(value)) / n_origins, .groups = "drop")

complete_dyads <- completeness %>%
  filter(completeness >= 0.9999) %>%
  select(destination, year)

calc_metrics <- function(dat) {
  dat %>%
    filter(!is.na(value), value >= 0) %>%
    group_by(destination, year) %>%
    mutate(
      total_students = sum(value, na.rm = TRUE),
      share = ifelse(total_students > 0, value / total_students, NA_real_)
    ) %>%
    summarise(
      total_students = first(total_students),
      n_positive = sum(value > 0, na.rm = TRUE),
      hhi = sum(share^2, na.rm = TRUE),
      top1_share = sum(sort(share, decreasing = TRUE)[1:min(1, n())], na.rm = TRUE),
      top3_share = sum(head(sort(share, decreasing = TRUE), 3), na.rm = TRUE),
      top5_share = sum(head(sort(share, decreasing = TRUE), 5), na.rm = TRUE),
      shannon = -sum(ifelse(share > 0, share * log(share), 0), na.rm = TRUE),
      .groups = "drop"
    ) %>%
    mutate(
      effective_origins = ifelse(hhi > 0, 1 / hhi, NA_real_),
      entropy_norm = ifelse(n_positive > 1, shannon / log(n_positive), 0)
    )
}

variants <- list(
  base = x,
  regular_only = x %>% filter(obs_flag == "[blank]"),
  no_definition_diff = x %>% filter(!str_detect(obs_flag, "d")),
  complete_100 = x %>% semi_join(complete_dyads, by = c("destination", "year")),
  strict = x %>%
    filter(obs_flag == "[blank]") %>%
    semi_join(complete_dyads, by = c("destination", "year"))
)

metrics_list <- lapply(variants, function(dat) {
  calc_metrics(dat %>% filter(destination %in% primary_dest)) %>% mutate(variant = NULL)
})
names(metrics_list) <- names(variants)

metric_cols <- c("total_students", "hhi", "shannon", "entropy_norm", "top1_share", "top3_share", "top5_share", "effective_origins")
base_metrics <- metrics_list$base %>% select(destination, year, all_of(metric_cols))

long <- bind_rows(lapply(names(metrics_list), function(v) {
  metrics_list[[v]] %>%
    select(destination, year, all_of(metric_cols)) %>%
    mutate(variant = v)
})) %>%
  inner_join(
    completeness %>% select(destination, year, completeness),
    by = c("destination", "year")
  )

write_csv(long, "pilot_q1/analysis_ready/completeness_sensitivity_metrics.csv")

deltas <- long %>%
  left_join(base_metrics, by = c("destination", "year"), suffix = c("", "_base")) %>%
  filter(variant != "base")

for (col in metric_cols) {
  deltas[[paste0("d_", col)]] <- deltas[[col]] - deltas[[paste0(col, "_base")]]
}

delta_cols <- paste0("d_", metric_cols)
write_csv(deltas, "pilot_q1/analysis_ready/completeness_sensitivity_deltas.csv")

sensitivity_summary <- deltas %>%
  group_by(variant) %>%
  summarise(
    n_country_years = n(),
    mean_abs_dhhi = mean(abs(d_hhi), na.rm = TRUE),
    max_abs_dhhi = max(abs(d_hhi), na.rm = TRUE),
    n_dhhi_gt_001 = sum(abs(d_hhi) > 0.01, na.rm = TRUE),
    mean_abs_dshannon = mean(abs(d_shannon), na.rm = TRUE),
    max_abs_dshannon = max(abs(d_shannon), na.rm = TRUE),
    mean_abs_dtop1 = mean(abs(d_top1_share), na.rm = TRUE),
    max_abs_dtop1 = max(abs(d_top1_share), na.rm = TRUE),
    mean_abs_dtop3 = mean(abs(d_top3_share), na.rm = TRUE),
    max_abs_dtop3 = max(abs(d_top3_share), na.rm = TRUE),
    mean_abs_dtop5 = mean(abs(d_top5_share), na.rm = TRUE),
    max_abs_dtop5 = max(abs(d_top5_share), na.rm = TRUE),
    mean_abs_dvolume = mean(abs(d_total_students), na.rm = TRUE),
    .groups = "drop"
  )
write_csv(sensitivity_summary, "pilot_q1/analysis_ready/completeness_sensitivity_summary.csv")

resilience <- function(dat) {
  if (nrow(dat) == 0) {
    return(tibble(
      destination = primary_dest,
      volume_retention = NA_real_,
      post_volume_ratio = NA_real_,
      shock_hhi_change = NA_real_,
      post_hhi_change = NA_real_
    ))
  }
  out <- dat %>%
    mutate(period = case_when(
      year %in% 2017:2019 ~ "baseline",
      year %in% 2020:2021 ~ "disruption",
      year %in% 2022:2024 ~ "post",
      TRUE ~ "other"
    )) %>%
    filter(period != "other") %>%
    group_by(destination, period) %>%
    summarise(mean_volume = mean(total_students, na.rm = TRUE), mean_hhi = mean(hhi, na.rm = TRUE), .groups = "drop") %>%
    pivot_wider(names_from = period, values_from = c(mean_volume, mean_hhi))
  for (p in c("baseline", "disruption", "post")) {
    for (m in c("mean_volume", "mean_hhi")) {
      col <- paste(m, p, sep = "_")
      if (!col %in% names(out)) out[[col]] <- NA_real_
    }
  }
  out %>%
    mutate(
      volume_retention = mean_volume_disruption / mean_volume_baseline,
      post_volume_ratio = mean_volume_post / mean_volume_baseline,
      shock_hhi_change = mean_hhi_disruption - mean_hhi_baseline,
      post_hhi_change = mean_hhi_post - mean_hhi_baseline
    ) %>%
    select(destination, volume_retention, post_volume_ratio, shock_hhi_change, post_hhi_change)
}

res_base <- resilience(metrics_list$base)
res_regular <- resilience(metrics_list$regular_only) %>% rename_with(~ paste0(.x, "_regular_only"), -destination)
res_strict <- resilience(metrics_list$strict) %>% rename_with(~ paste0(.x, "_strict"), -destination)
resilience_sensitivity <- full_join(res_base, res_regular, by = "destination") %>%
  full_join(res_strict, by = "destination")
write_csv(resilience_sensitivity, "pilot_q1/analysis_ready/resilience_flag_sensitivity.csv")

resource_cols <- c("volume_retention", "post_volume_ratio", "shock_hhi_change", "post_hhi_change")
resilience_summary <- bind_rows(lapply(c("regular_only", "strict"), function(v) {
  tibble(
    variant = v,
    indicator = resource_cols,
    n_sign_flips_base = sapply(resource_cols, function(col) {
      alt <- paste0(col, "_", v)
      sum(sign(resilience_sensitivity[[col]]) != sign(resilience_sensitivity[[alt]]), na.rm = TRUE)
    }),
    mean_abs_difference = sapply(resource_cols, function(col) {
      alt <- paste0(col, "_", v)
      mean(abs(resilience_sensitivity[[alt]] - resilience_sensitivity[[col]]), na.rm = TRUE)
    })
  )
}))
write_csv(resilience_summary, "pilot_q1/analysis_ready/resilience_flag_sensitivity_summary.csv")

cat("\n=== SENSIBILIDAD A COMPLETITUD Y BANDERAS ===\n")
cat("Destinos primarios:", length(primary_dest), " Orígenes:", n_origins, "\n")
print(sensitivity_summary)
cat("\nResumen de resiliencia:\n")
print(resilience_summary)

if (any(long$variant == "strict" & is.na(long$hhi))) {
  cat("BLOCK: métricas faltantes en la variante estricta.\n")
} else {
  cat("PASS: sensibilidad calculada para todas las variantes.\n")
}
