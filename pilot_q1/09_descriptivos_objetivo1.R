suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
})

input <- "pilot_q1/analysis_ready/primary_country_year_metrics.csv"
out_tab <- "pilot_q1/analysis_ready/objetivo1_tablas"
out_fig <- "pilot_q1/analysis_ready/objetivo1_figuras"
dir.create(out_tab, recursive = TRUE, showWarnings = FALSE)
dir.create(out_fig, recursive = TRUE, showWarnings = FALSE)

dat <- read_csv(input, show_col_types = FALSE)

stopifnot(
  nrow(dat) == 300L,
  n_distinct(dat$destination) == 25L,
  n_distinct(dat$year) == 12L,
  !any(is.na(dat$hhi))
)

dat <- dat %>%
  mutate(
    period = case_when(
      year %in% 2017:2019 ~ "baseline",
      year %in% 2020:2021 ~ "disruption",
      year %in% 2022:2024 ~ "post",
      TRUE ~ "other"
    )
  )

analisis <- character()

# 1. Resumen del panel -------------------------------------------------------

t1 <- dat %>%
  summarise(
    destinos = n_distinct(destination),
    anios = n_distinct(year),
    observaciones = n(),
    total_medio = round(mean(total_students), 0),
    total_mediano = round(median(total_students), 0),
    hhi_medio = round(mean(hhi), 3),
    hhi_mediano = round(median(hhi), 3),
    origenes_efectivos_medio = round(mean(effective_origins), 2)
  )

print(t1)
write_csv(t1, file.path(out_tab, "t1_resumen_panel.csv"))

analisis[1] <- sprintf(
  "1. Panel balanceado de %d receptores y %d anios (%d observaciones). El HHI medio es %.3f y el numero efectivo de origenes es %.2f: la concentracion es moderada y varia entre destinos.",
  t1$destinos, t1$anios, t1$observaciones, t1$hhi_medio, t1$origenes_efectivos_medio
)

# 2. Distribucion de la concentracion entre destinos ------------------------

por_destino <- dat %>%
  group_by(destination) %>%
  summarise(
    hhi_medio = mean(hhi),
    hhi_min = min(hhi),
    hhi_max = max(hhi),
    origenes_efectivos_medio = mean(effective_origins),
    top1_medio = mean(top1_share),
    .groups = "drop"
  ) %>%
  arrange(desc(hhi_medio))

mas_concentrados <- head(por_destino, 5)
menos_concentrados <- tail(por_destino, 5)

t2 <- rbind(
  mas_concentrados %>% mutate(grupo = "mayor concentracion"),
  menos_concentrados %>% mutate(grupo = "menor concentracion")
)

print(t2)
write_csv(t2, file.path(out_tab, "t2_hhi_extremos.csv"))

png(file.path(out_fig, "f1_distribucion_hhi.png"), width = 1800, height = 900, res = 150)
par(mfrow = c(1, 2), mar = c(4, 4, 2, 1))
hist(dat$hhi, breaks = 20, col = "grey80", border = "white",
     main = "Distribucion del HHI (300 destino-anio)", xlab = "HHI")
abline(v = mean(dat$hhi), col = "red", lwd = 2)
boxplot(hhi ~ destination, data = dat, las = 2, cex.axis = 0.6,
        col = "grey85", main = "HHI por destino", ylab = "HHI")
par(mfrow = c(1, 1))
dev.off()

analisis[2] <- sprintf(
  "2. Los destinos mas concentrados son %s (HHI medio %.3f) y los menos concentrados %s (%.3f). La Figura 1 muestra dispersion interna en todos los casos; no es un ranking de desempeno sino de composicion de origenes.",
  paste(mas_concentrados$destination, collapse = ", "), mas_concentrados$hhi_medio[1],
  paste(menos_concentrados$destination, collapse = ", "),
  menos_concentrados$hhi_medio[nrow(menos_concentrados)]
)

# 3. Evolucion temporal y ventanas predefinidas -----------------------------

anual <- dat %>%
  group_by(year) %>%
  summarise(
    hhi_medio = mean(hhi),
    top1_medio = mean(top1_share),
    origenes_efectivos_medio = mean(effective_origins),
    total_medio = mean(total_students),
    .groups = "drop"
  )

por_periodo <- dat %>%
  filter(period != "other") %>%
  mutate(period = factor(period, levels = c("baseline", "disruption", "post"))) %>%
  group_by(period) %>%
  summarise(
    n = n(),
    hhi_medio = mean(hhi),
    top1_medio = mean(top1_share),
    origenes_efectivos_medio = mean(effective_origins),
    total_medio = mean(total_students),
    .groups = "drop"
  )

print(anual)
print(por_periodo)
write_csv(anual, file.path(out_tab, "t3_anual.csv"))
write_csv(por_periodo, file.path(out_tab, "t3_periodos.csv"))

png(file.path(out_fig, "f2_evolucion_temporal.png"), width = 1800, height = 900, res = 150)
par(mfrow = c(1, 2), mar = c(4, 4, 2, 1))
plot(anual$year, anual$hhi_medio, type = "b", pch = 19,
     xlab = "Anio", ylab = "HHI medio", main = "Concentracion de origenes")
abline(v = c(2016.5, 2019.5, 2021.5), lty = 3, col = "grey50")
plot(anual$year, anual$top1_medio, type = "b", pch = 19, col = "steelblue",
     xlab = "Anio", ylab = "Top-1 medio", main = "Participacion del principal origen")
abline(v = c(2016.5, 2019.5, 2021.5), lty = 3, col = "grey50")
par(mfrow = c(1, 1))
dev.off()

hhi_p <- setNames(por_periodo$hhi_medio, por_periodo$period)
top_p <- setNames(por_periodo$top1_medio, por_periodo$period)

analisis[3] <- sprintf(
  "3. El HHI medio pasa de %.3f en 2017-2019 a %.3f en 2020-2021 y %.3f en 2022-2024; el principal origen pasa de %.3f a %.3f en la disrupcion. La Figura 2 muestra que el cambio es gradual y se lee como asociacion temporal, no como efecto causal.",
  hhi_p[["baseline"]], hhi_p[["disruption"]], hhi_p[["post"]],
  top_p[["baseline"]], top_p[["disruption"]]
)

# 4. Resiliencia descriptiva -------------------------------------------------

por_destino_periodo <- dat %>%
  filter(period != "other") %>%
  group_by(destination, period) %>%
  summarise(
    total_medio = mean(total_students),
    hhi_medio = mean(hhi),
    .groups = "drop"
  )

resiliencia <- por_destino_periodo %>%
  group_by(destination) %>%
  summarise(
    hhi_base = hhi_medio[period == "baseline"],
    retencion_volumen = total_medio[period == "disruption"] / total_medio[period == "baseline"],
    ratio_post = total_medio[period == "post"] / total_medio[period == "baseline"],
    cambio_hhi_shock = hhi_medio[period == "disruption"] - hhi_medio[period == "baseline"],
    .groups = "drop"
  )

t4 <- resiliencia %>%
  summarise(
    n = n(),
    retencion_mediana = round(median(retencion_volumen), 3),
    retencion_min = round(min(retencion_volumen), 3),
    retencion_max = round(max(retencion_volumen), 3),
    n_retencion_ge1 = sum(retencion_volumen >= 1),
    n_ratio_post_ge1 = sum(ratio_post >= 1)
  )

print(t4)
write_csv(resiliencia, file.path(out_tab, "t4_resiliencia_por_destino.csv"))
write_csv(t4, file.path(out_tab, "t4_resiliencia_resumen.csv"))

png(file.path(out_fig, "f3_concentracion_retencion.png"), width = 1200, height = 900, res = 150)
plot(resiliencia$hhi_base, resiliencia$retencion_volumen,
     pch = 19, col = "grey40",
     xlab = "HHI 2017-2019", ylab = "Retencion de volumen 2020-2021",
     main = "Concentracion previa y retencion")
abline(h = 1, lty = 2, col = "red")
lo <- lowess(resiliencia$hhi_base, resiliencia$retencion_volumen)
lines(lo$x, lo$y, col = "steelblue", lwd = 2)
dev.off()

analisis[4] <- sprintf(
  "4. %d de %d receptores mantuvieron o superaron el volumen prepandemia durante 2020-2021 (retencion mediana %.2f). La Figura 3 muestra la asociacion descriptiva entre concentracion previa y retencion; no se interpreta como efecto causal.",
  t4$n_retencion_ge1, t4$n, t4$retencion_mediana
)

writeLines(analisis, file.path(out_tab, "objetivo1_analisis.txt"))
cat("\n=== ANALISIS BREVE - OBJETIVO 1 ===\n")
cat(paste0(analisis, "\n"), sep = "")
