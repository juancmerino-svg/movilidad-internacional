# 05. Efecto de completitud 95% sobre métricas

## Actividad solicitada
Examinar cómo la completitud del 95 % afecta la estimación del HHI, la entropía y las participaciones Top-1, Top-3 y Top-5.

## Estado
**REALIZADO / REVIEW**.

## Evidencia

- Script: `pilot_q1/08_sensitivity_completeness.R`.
- Salidas: `pilot_q1/analysis_ready/completeness_sensitivity_metrics.csv`, `completeness_sensitivity_deltas.csv`, `completeness_sensitivity_summary.csv`.
- Auditoría 0017 §5.

## Diseño de sensibilidad

Variantes evaluadas sobre muestra primaria: `base`, `regular_only`, `no_definition_diff`, `complete_100`, `strict`. El denominador de completitud es el universo global de 211 orígenes.

## Impacto observado (resumen)

| Variante | n país-año | |ΔHHI| medio | máx | |ΔEntropía| medio | máx | |ΔTop1| medio | máx | |ΔTop3| máx | |ΔTop5| máx |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| complete_100 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| no_definition_diff | 271 | 0.00356 | 0.884 | 0.01316 | 3.148 | 0.00298 | 0.735 | 0.464 | 0.410 |
| regular_only | 266 | 0.00362 | 0.884 | 0.01341 | 3.148 | 0.00303 | 0.735 | 0.464 | 0.410 |
| strict | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

## Hallazgos

- En promedio, el impacto es pequeño; en casos puntuales es grande (CH 2013: HHI 0.884→1.000; MK 2018: 0.331→0.399, según auditoría).
- Completar al 100% no es operativo (2 país-año en 100%; 1 en variante estricta); no se adopta como regla.
- Top-k debe reportarse como participación dentro de orígenes observados, no como cuota del total mundial.

## Decisión

Mantener regla congelada del 95% como base. Informar sensibilidad y casos extremos en cualquier redacción/modelado. Auditoría 0017 §5: **REVIEW**.
