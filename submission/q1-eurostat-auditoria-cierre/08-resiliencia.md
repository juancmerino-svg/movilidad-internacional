# 08. Interpretación de indicadores de resiliencia

## Actividad solicitada
Revisar la interpretación de los indicadores de resiliencia, distinguiendo cambios de volumen, composición de orígenes y variaciones asociadas a la pandemia.

## Estado
**REALIZADO / PASS condicionado**.

## Evidencia

- Regla congelada: `pilot_q1/design-freeze.md` §6–7.
- Implementación: `pilot_q1/06_build_analysis_panel.R` (métricas por período).
- Salidas: `pilot_q1/analysis_ready/primary_resilience_metrics.csv`, `resilience_flag_sensitivity.csv`, `resilience_flag_sensitivity_summary.csv`.
- Auditoría 0017 §8.

## Indicadores preespecificados

| Indicador | Fórmula | Interpretación |
|---|---|---|
| `volume_retention` | `mean(total_2020_2021) / mean(total_2017_2019)` | Retención de volumen durante disrupción; <1 caída, =1 mantenimiento, >1 superior |
| `post_volume_ratio` | `mean(total_2022_2024) / mean(total_2017_2019)` | Nivel posterior relativo; no llamar “recuperación” si no cayó |
| `shock_hhi_change` | `mean(HHI_2020_2021) - mean(HHI_2017_2019)` | Cambio de concentración durante disrupción; >0 mayor concentración |
| `post_hhi_change` | `mean(HHI_2022_2024) - mean(HHI_2017_2019)` | Cambio posterior de concentración vs. línea base |

## Ventanas predefinidas

- Línea base: 2017–2019.
- Disrupción: 2020–2021.
- Posterior: 2022–2024.

## Sensibilidad por banderas

`resilience_flag_sensitivity_summary.csv`: `n_sign_flips_base = 0` para los cuatro indicadores en variantes `regular_only` y `strict` (donde aplica). La dirección cualitativa de resiliencia no se invierte por tratamiento de banderas en la muestra primaria.

## Reglas de interpretación (obligatorias)

- Distinguir **volumen** (retención/ratio) de **composición/concentración de orígenes** (ΔHHI).
- Tratar 2020–2021 como **disrupción asociada a la pandemia**, no como efecto causal identificado.
- No usar “recuperación” si el sistema no cayó bajo la línea base.
- Reportar asociaciones, no causalidad, sin estrategia identificadora adicional.

Auditoría 0017 §8: **PASS condicionado**.
