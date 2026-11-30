# 04. Totales bilaterales vs. totales oficiales

## Actividad solicitada
Comparar los totales bilaterales sumados con los totales oficiales disponibles, documentando diferencias y limitaciones de cobertura.

## Estado
**REALIZADO / REVIEW**.

## Evidencia

- Script: `pilot_q1/07_audit_eurostat_codes_flags.R`.
- Comparación detallada: `pilot_q1/eurostat_definitions/totals_comparison.csv`.
- Resumen: `pilot_q1/eurostat_definitions/totals_summary.csv`.
- Auditoría 0017 §4.

## Método

Se compara `bilateral_sum + NSP` (suma de pares bilaterales observados + not specified) contra `WRL_X_REP` (World total except for the reporting country), por destino-año.

## Resumen

| Métrica | Valor |
|---|---:|
| Destino-año evaluados | 424 |
| Con total oficial disponible | 411 |
| Reconcilian dentro de 1% | 349 |
| Sin detalle bilateral (total oficial >0, bilateral 0) | 22 |
| Requieren revisión (>1% diferencia u otros casos) | 40 |
| Razón mediana (válidos) | 0.9991 |
| Razón mínima | 0.0786 |
| Razón máxima | 1.0162 |

## Casos sin detalle bilateral (no usar para composición de orígenes)

DE 2014–2019, NL 2017/2020–2022, SI 2015–2024, TR 2013 (y ME 2016 según auditoría). Tienen total oficial pero suma bilateral cero; no deben usarse para afirmar composición de orígenes.

## Limitaciones documentadas

- Cobertura efectiva: 211 orígenes y filas agregadas fuera de la matriz por diseño.
- Las diferencias pueden reflejar confidencialidad, NSP, cobertura bilateral incompleta o definiciones de reporte.
- Casos con diferencia grande (ej. BE 2015 ratio 0.27; DE 2013 ratio 0.079) requieren cautela y no deben leerse como composición completa.
- Auditoría 0017 §4: **REVIEW**.
