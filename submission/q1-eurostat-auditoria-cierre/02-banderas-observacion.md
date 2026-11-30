# 02. Banderas de observación y confidencialidad

## Actividad solicitada
Auditar el significado de las banderas de observación y distinguir valores observados, faltantes, confidenciales, provisionales y no aplicables cuando corresponda.

## Estado
**REALIZADO**.

## Evidencia

- Script: `pilot_q1/07_audit_eurostat_codes_flags.R`.
- Diccionario oficial/uso: `pilot_q1/eurostat_definitions/flag_dictionary.csv`.
- Cruce bandera × valor × confidencialidad: `pilot_q1/eurostat_definitions/flag_observation_audit.csv`.
- Codelists: `OBS_FLAG/1.39`, `CONF_STATUS/1.2`.

## Clasificación observada

| Obs. flag | Conf. | Estado valor | Detalle | n |
|---|---|---|---|---:|
| `[blank]` | C | missing | confidencial faltante | 2100 |
| `[blank]` | `[blank]` | observed | observado regular | 71465 |
| `b` | `[blank]` | observed | break in time series | 418 |
| `bd` | `[blank]` | observed | break + definición distinta | 1051 |
| `d` | `[blank]` | missing | faltante con definición distinta | 3157 |
| `d` | `[blank]` | observed | definición distinta | 6913 |
| `de` | `[blank]` | observed | definición distinta + estimado | 210 |
| `e` | `[blank]` | observed | estimado | 1259 |
| `m` | `[blank]` | missing | no aplicable / no puede existir | 795 |

## Conclusiones

- **Observados**: 81,316 (incluye `[blank]`, `b`, `bd`, `d`, `de`, `e`).
- **Faltantes**: 6,052 (incluye `[blank]+C` confidencial, `d` faltante, `m` no aplicable).
- **Confidenciales**: expresados como ausencia de valor con `CONF_STATUS=C`; no hay valores observados con confidencialidad `C`.
- **Provisionales**: no hay banderas `p` en la extracción.
- **No aplicables**: `m` (“missing value; data cannot exist”), 795 filas, todas sin valor.

## Tratamiento

El panel congelado incluye todos los valores observados con bandera, sin distinción. La sensibilidad por banderas (`08_sensitivity_completeness.R`) muestra cambios pequeños en promedio pero grandes en casos puntuales (CH 2013, MK 2018). Decisión: conservar regla congelada como estimación principal; reportar sensibilidad; no describir todas las observaciones como regulares. Auditoría 0017 §2: **REVIEW**.
