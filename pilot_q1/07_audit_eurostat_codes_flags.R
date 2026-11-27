suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(tidyr)
  library(stringr)
  library(xml2)
  library(tibble)
})

options(timeout = 600)
dir.create("pilot_q1/eurostat_definitions", recursive = TRUE, showWarnings = FALSE)

input_file <- "pilot_q1/eurostat_mobs02.csv"
raw <- readr::read_csv(
  input_file,
  show_col_types = FALSE,
  progress = FALSE,
  name_repair = "minimal"
)

api_base <- "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/"
dataset_id <- "EDUC_UOE_MOBS02"

fetch_xml <- function(path) {
  tmp <- tempfile(fileext = ".xml")
  download.file(paste0(api_base, path), tmp, mode = "wb", quiet = TRUE, timeout = 300)
  read_xml(tmp)
}

parse_codelist <- function(doc) {
  ns <- xml_ns(doc)
  nodes <- xml_find_all(doc, ".//*[local-name()='Code']")
  tibble(
    code = xml_attr(nodes, "id"),
    label = vapply(nodes, function(n) {
      lab <- xml_find_first(n, ".//*[local-name()='Name' and @xml:lang='en']")
      if (length(lab)) xml_text(lab) else ""
    }, character(1))
  )
}

flow <- fetch_xml(paste0("dataflow/ESTAT/", dataset_id))
flow_ref <- xml_find_first(flow, ".//*[local-name()='Dataflow']/*[local-name()='Structure']/*[local-name()='Ref']")
dsd_version <- xml_attr(flow_ref, "version")
dsd <- fetch_xml(paste0("datastructure/ESTAT/", dataset_id, "/", dsd_version))

ref_nodes <- xml_find_all(dsd, ".//*[local-name()='Dimension' or local-name()='Attribute']")
refs <- bind_rows(lapply(ref_nodes, function(n) {
  r <- xml_find_first(n, ".//*[local-name()='Enumeration']/*[local-name()='Ref']")
  if (length(r) == 0) return(NULL)
  tibble(
    dimension = xml_attr(n, "id"),
    codelist_id = xml_attr(r, "id"),
    codelist_version = xml_attr(r, "version")
  )
}))

get_cl <- function(id, version) {
  out <- parse_codelist(fetch_xml(paste0("codelist/ESTAT/", id, "/", version)))
  out$codelist_id <- id
  out$codelist_version <- version
  out
}

cl_geo <- get_cl("GEO", refs$codelist_version[refs$dimension == "geo"])
cl_partner <- get_cl("PARTNER", refs$codelist_version[refs$dimension == "partner"])
cl_flag <- get_cl("OBS_FLAG", refs$codelist_version[refs$dimension == "OBS_FLAG"])
cl_conf <- get_cl("CONF_STATUS", refs$codelist_version[refs$dimension == "CONF_STATUS"])

write_csv(cl_geo, "pilot_q1/eurostat_definitions/codelist_geo.csv")
write_csv(cl_partner, "pilot_q1/eurostat_definitions/codelist_partner.csv")
write_csv(cl_flag, "pilot_q1/eurostat_definitions/codelist_obs_flag.csv")
write_csv(cl_conf, "pilot_q1/eurostat_definitions/codelist_conf_status.csv")

registry <- tibble(
  dataset = dataset_id,
  dataflow_version = xml_attr(xml_find_first(flow, ".//*[local-name()='Dataflow']"), "version"),
  dsd_version = dsd_version,
  extraction_date = as.character(Sys.Date()),
  api_base = api_base,
  source_csv = input_file,
  source_md5 = unname(tools::md5sum(input_file)),
  codelist_geo = paste0("GEO/", refs$codelist_version[refs$dimension == "geo"]),
  codelist_partner = paste0("PARTNER/", refs$codelist_version[refs$dimension == "partner"]),
  codelist_obs_flag = paste0("OBS_FLAG/", refs$codelist_version[refs$dimension == "OBS_FLAG"]),
  codelist_conf_status = paste0("CONF_STATUS/", refs$codelist_version[refs$dimension == "CONF_STATUS"])
)
write_csv(registry, "pilot_q1/eurostat_definitions/source_registry.csv")

aggregate_pattern <- paste0(
  "^(European Union|Euro area|Franc Zone|World total|Europe|Africa|Asia|",
  "Northern America|Latin America|Oceania|Not specified)"
)
territory_pattern <- "(Islands|Kosovo|Hong Kong|Macao|Palestine|Mayotte|Faroes|Sark|Guernsey|Jersey|Isle of Man|Gibraltar|Antarctica)"

classify_codes <- function(cl, dimension, used_codes) {
  cl %>%
    mutate(
      dimension = dimension,
      two_letter = str_detect(code, "^[A-Z]{2}$"),
      aggregate = str_detect(label, aggregate_pattern),
      in_extract = code %in% used_codes,
      category = case_when(
        aggregate ~ "aggregate",
        two_letter ~ "country_or_territory",
        TRUE ~ "other_excluded_code"
      ),
      in_matrix = two_letter & !aggregate & in_extract,
      review_note = case_when(
        aggregate & two_letter ~ "two_letter_aggregate_excluded_explicitly",
        two_letter & str_detect(label, territory_pattern) ~ "territory_allowed_by_frozen_definition",
        two_letter & str_detect(label, "Greece") ~ "eurostat_code_EL_not_ISO_GR",
        two_letter & str_detect(label, "United Kingdom") ~ "eurostat_code_UK_not_ISO_GB",
        TRUE ~ ""
      )
    ) %>%
    select(dimension, code, label, two_letter, aggregate, in_extract, in_matrix, category, review_note)
}

code_classification <- bind_rows(
  classify_codes(cl_geo, "geo", unique(raw$geo)),
  classify_codes(cl_partner, "partner", unique(raw$partner))
)
write_csv(code_classification, "pilot_q1/eurostat_definitions/code_classification.csv")

code_summary <- code_classification %>%
  group_by(dimension) %>%
  summarise(
    n_codelist = n(),
    n_two_letter_codelist = sum(two_letter),
    n_two_letter_aggregate = sum(two_letter & aggregate),
    n_two_letter_in_extract = sum(two_letter & in_extract),
    n_two_letter_aggregate_in_extract = sum(two_letter & aggregate & in_extract),
    n_in_matrix = sum(in_matrix),
    .groups = "drop"
  )
write_csv(code_summary, "pilot_q1/eurostat_definitions/code_audit_summary.csv")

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
    obs_flag = ifelse(is.na(OBS_FLAG) | OBS_FLAG == "", "[blank]", OBS_FLAG),
    conf_status = ifelse(is.na(CONF_STATUS), "[blank]", CONF_STATUS)
  )

flag_state <- x %>%
  mutate(
    value_state = ifelse(is.na(value), "missing", "observed"),
    state_detail = case_when(
      value_state == "missing" & conf_status == "C" ~ "confidential_missing",
      value_state == "missing" & str_detect(obs_flag, "m") ~ "not_applicable_missing",
      value_state == "missing" ~ "other_missing",
      str_detect(obs_flag, "d") ~ "observed_definition_differs",
      str_detect(obs_flag, "e") ~ "observed_estimated",
      str_detect(obs_flag, "b") ~ "observed_break",
      str_detect(obs_flag, "p") ~ "observed_provisional",
      TRUE ~ "observed_regular"
    )
  )

flag_observation_audit <- flag_state %>%
  count(obs_flag, conf_status, value_state, state_detail, name = "n") %>%
  arrange(obs_flag, conf_status, value_state)
write_csv(flag_observation_audit, "pilot_q1/eurostat_definitions/flag_observation_audit.csv")

flag_usage <- flag_state %>% count(obs_flag, name = "n_rows") %>% rename(code = obs_flag)
flag_dictionary <- cl_flag %>%
  mutate(official_label = ifelse(label == "", NA_character_, label)) %>%
  select(code, official_label) %>%
  bind_rows(tibble(code = "[blank]", official_label = "no flag (regular observation)")) %>%
  left_join(flag_usage, by = "code") %>%
  mutate(n_rows = replace_na(n_rows, 0)) %>%
  left_join(
    flag_state %>% group_by(obs_flag) %>%
      summarise(n_missing = sum(is.na(value)), n_observed = sum(!is.na(value)), .groups = "drop") %>%
      rename(code = obs_flag),
    by = "code"
  ) %>%
  mutate(
    n_missing = replace_na(n_missing, 0),
    n_observed = replace_na(n_observed, 0),
    value_state = case_when(
      n_rows == 0 ~ "not_present_in_extract",
      n_missing == n_rows ~ "missing_only",
      n_observed == n_rows ~ "observed_only",
      TRUE ~ "mixed"
    ),
    treatment = case_when(
      n_rows == 0 ~ "not_applicable",
      n_missing == n_rows ~ "excluded_as_missing",
      str_detect(code, "m") ~ "excluded_as_not_applicable",
      str_detect(official_label, "definition differs|estimated|break") ~ "include_with_sensitivity_check",
      str_detect(official_label, "provisional|low reliability|forecast|imputed") ~ "include_with_caution",
      TRUE ~ "include_as_regular"
    )
  )
write_csv(flag_dictionary, "pilot_q1/eurostat_definitions/flag_dictionary.csv")

confidential <- flag_observation_audit %>%
  filter(conf_status == "C") %>%
  summarise(n = sum(n), n_with_value = 0, .groups = "drop")

bilateral <- x %>%
  group_by(destination, year) %>%
  summarise(bilateral_sum = sum(value, na.rm = TRUE), n_observed = sum(!is.na(value)), .groups = "drop")

official <- raw %>%
  filter(unit == "NR", sex == "T", isced11 == "ED5-8", partner %in% c("WRL_X_REP", "NSP")) %>%
  transmute(destination = geo, year = as.integer(TIME_PERIOD), partner, value = OBS_VALUE) %>%
  pivot_wider(names_from = partner, values_from = value) %>%
  rename(official_world_excl_reporting = WRL_X_REP, not_specified = NSP)

totals_comparison <- left_join(bilateral, official, by = c("destination", "year")) %>%
  mutate(
    bilateral_plus_nsp = bilateral_sum + not_specified,
    difference = bilateral_plus_nsp - official_world_excl_reporting,
    ratio = bilateral_plus_nsp / official_world_excl_reporting,
    coverage_status = case_when(
      is.na(official_world_excl_reporting) ~ "official_total_unavailable",
      bilateral_sum == 0 & official_world_excl_reporting > 0 ~ "no_bilateral_detail",
      abs(ratio - 1) <= 0.01 ~ "reconciles_within_1pct",
      TRUE ~ "difference_requires_review"
    )
  )
write_csv(totals_comparison, "pilot_q1/eurostat_definitions/totals_comparison.csv")

totals_summary <- totals_comparison %>%
  summarise(
    n_destination_years = n(),
    n_official_available = sum(!is.na(official_world_excl_reporting)),
    n_reconciles = sum(coverage_status == "reconciles_within_1pct"),
    n_no_bilateral_detail = sum(coverage_status == "no_bilateral_detail"),
    n_review = sum(coverage_status == "difference_requires_review"),
    median_ratio_valid = median(ratio[bilateral_sum > 0], na.rm = TRUE),
    min_ratio_valid = min(ratio[bilateral_sum > 0], na.rm = TRUE),
    max_ratio_valid = max(ratio[bilateral_sum > 0], na.rm = TRUE)
  )
write_csv(totals_summary, "pilot_q1/eurostat_definitions/totals_summary.csv")

cat("\n=== AUDITORÍA DE CÓDIGOS, BANDERAS Y TOTALES ===\n")
print(code_summary)
cat("\nAgregados de dos letras en codelist (excluidos explícitamente):\n")
print(filter(code_classification, two_letter & aggregate) %>% select(dimension, code, label))
cat("\nAgregados de dos letras presentes en la extracción:\n")
print(filter(code_classification, two_letter & aggregate & in_extract) %>% select(dimension, code, label))
cat("\nBanderas observadas:\n")
print(filter(flag_dictionary, n_rows > 0) %>% select(code, official_label, n_rows, n_missing, n_observed, value_state, treatment))
cat("\nConfidenciales (todos sin valor):", confidential$n, "\n")
cat("\nTotales:\n")
print(totals_summary)

if (any(code_classification$two_letter & code_classification$aggregate & code_classification$in_extract)) {
  cat("BLOCK: hay agregados de dos letras en la matriz analítica.\n")
} else if (any(flag_observation_audit$value_state == "observed" & flag_observation_audit$conf_status == "C")) {
  cat("BLOCK: hay valores observados con estatus confidencial.\n")
} else {
  cat("PASS técnico: sin agregados de dos letras ni valores confidenciales observados en la matriz.\n")
  cat("REVIEW científico: verificar banderas d/de/bd y cobertura de orígenes antes de inferencia.\n")
}
