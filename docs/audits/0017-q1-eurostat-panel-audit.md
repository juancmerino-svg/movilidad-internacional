# Auditoría del panel Q1 — Eurostat UOE `educ_uoe_mobs02`

Fecha: 2026-11-27

## Resultado general

Estado: **REVIEW**. El panel primario es reproducible y no cambia respecto de la congelación, pero dos frentes siguen abiertos para inferencia o redacción definitiva: el tratamiento de las banderas de observación y la cobertura bilateral frente a los totales oficiales. La inferencia causal sigue bloqueada por diseño.

Fuente auditada: extracción propia de la API SDMX 2.1 de Eurostat, 2013–2024, `pilot_q1/eurostat_mobs02.csv` (1,473,995 filas; MD5 `92c75d0c764b700508dba6284242a047`). Versiones estructurales: dataflow 1.0, DSD 58.0, codelists GEO 29.0, PARTNER 31.4, OBS_FLAG 1.39, CONF_STATUS 1.2. Registro completo en `pilot_q1/eurostat_definitions/source_registry.csv`.

Evidencia nueva: `pilot_q1/07_audit_eurostat_codes_flags.R`, `pilot_q1/08_sensitivity_completeness.R` y sus salidas en `pilot_q1/eurostat_definitions/` y `pilot_q1/analysis_ready/`.

## 1. Códigos `geo` y `partner`

- **PASS técnico / REVIEW interpretativo.** El criterio de dos letras por sí solo no es seguro: las codelists oficiales contienen agregados con código de dos letras en ambas dimensiones (`EU`, `EA`, `FZ` — Unión Europea, eurozona y Zona Franco; ver `code_classification.csv`). Ninguno de ellos aparece en la extracción vigente (`n_two_letter_aggregate_in_extract = 0`), por lo que la matriz analítica no incorporó agregados.
- Corrección aplicada: exclusión explícita de `EU`, `EA`, `FZ` en `04_audit_eurostat_matrix.R`, `05_audit_eurostat_quality.R` y `06_build_analysis_panel.R`. La muestra y las métricas no se modifican; la guardia evita que una revisión futura de Eurostat cuele agregados.
- Matriz resultante: 39 destinos y 211 orígenes. Se conservan territorios (`HK`, `MO`, `XK`, `CW`, `SX`, `KY`, `TC`, `VG`, `CK`, `NU`, `TK`, `GI`) y códigos no ISO (`EL` para Grecia, `UK` para Reino Unido), coherentes con la definición congelada de "país/territorio de origen". Deben declararse como tales en la redacción; `XK` (Kosovo*) no es un código ISO 3166-1 oficial.

## 2. Banderas de observación y estatus de confidencialidad

- **REVIEW.** Diccionario oficial en `flag_dictionary.csv`; cruce con el valor en `flag_observation_audit.csv`.
- Filas analíticas: 87,368. Observadas: 81,316. Faltantes: 6,052.
  - `[blank]`: 71,465 observadas y 2,100 faltantes; estas últimas tienen `CONF_STATUS = C` (confidencial), sin valor publicado.
  - `b` (ruptura de serie): 418 observadas. `bd` (ruptura + definición distinta): 1,051. `d` (definición distinta): 6,913 observadas y 3,157 faltantes. `de` (definición distinta + estimado): 210. `e` (estimado): 1,259.
  - `m` ("missing value; data cannot exist"): 795, todas sin valor; corresponde a "no aplicable / dato que no puede existir" en la codificación vigente (sustituye al antiguo `z`).
  - No hay banderas `p` (provisional), `f`, `u`, `i`, `c` ni ningún valor observado con `CONF_STATUS = C`. La confidencialidad se expresa aquí como ausencia de valor, ya que desde 2025 Eurostat la separa en `CONF_STATUS`.
- El panel congelado incluye todos los valores observados con bandera, sin distinción. La sensibilidad (`08_sensitivity_completeness.R`) muestra que quitar las banderas cambia poco en promedio (|ΔHHI| medio 0.0036) pero mucho en casos puntuales: CH 2013 pasa de HHI 0.884 a 1.000 y MK 2018 de 0.331 a 0.399. Por tanto, esos dos país-año dependen de observaciones con bandera.
- Decisión: conservar la regla congelada como estimación principal (no imputar, no eliminar observaciones observadas) e informar la sensibilidad. No describir todas las observaciones como "regulares".

## 3. Unidades y denominadores de las participaciones

- **PASS.** Todas las filas analíticas usan `unit = NR`, `sex = T`, `isced11 = ED5-8` y el filtro de origen/destino individual. El denominador de `s_ijt` es la suma de valores no faltantes y no negativos de ese destino-año (`06_build_analysis_panel.R:81-85`), sin agregados `WRL_X_REP`, `NSP` ni `EU27_2020`. Los faltantes no se convierten en cero. Participaciones y HHI son, por tanto, condicionales al conjunto observado, no al universo teórico de 211 orígenes.

## 4. Totales bilaterales frente a totales oficiales

- **REVIEW.** Comparación reproducible en `totals_comparison.csv`: bilateral observado + `NSP` frente a `WRL_X_REP` ("World total except for the reporting country").
- 424 destino-año evaluados; 411 con total oficial disponible; 349 concilian dentro del 1 %; 22 sin detalle bilateral (el total oficial es positivo pero la suma bilateral es cero, p. ej. DE 2013–2018, NL 2020–2022, TR 2013); 40 requieren revisión. La razón mediana es 0.9991 (rango válido 0.0786–1.0162).
- Limitación documentada: la cobertura efectiva es de 211 orígenes y las filas agregadas quedan fuera de la matriz por diseño. Los casos sin detalle bilateral no deben usarse para afirmar composición de orígenes, aunque el total oficial exista.

## 5. Efecto de la completitud del 95 %

- **REVIEW.** El denominador de completitud es el universo global de 211 orígenes (`06_build_analysis_panel.R:46,52`). Los 25 receptores primarios cumplen 12/12 años al 95 %.
- La completitud del 100 % solo se da en 2 de 300 país-año de la muestra primaria y la variante estricta (100 % + solo banderas vacías) en 1; un umbral del 100 % no es operativo y no se adopta.
- La sensibilidad (`completeness_sensitivity_summary.csv`): |ΔHHI| medio 0.0036, máximo 0.884; |Δentropía| medio 0.0134, máximo 3.148; |ΔTop-1| medio 0.0030, máximo 0.735; |ΔTop-3| medio 0.0021 y |ΔTop-5| medio 0.0019. Las participaciones Top-k deben presentarse como participación dentro de los orígenes observados, no como cuota del total mundial.

## 6. Muestra primaria de 25 receptores

- **PASS.** Reconstruida con `06_build_analysis_panel.R`: AT, BE, BG, CH, CY, CZ, DK, EE, FI, FR, HR, HU, IE, IS, LT, LU, LV, MK, MT, NO, PL, PT, RO, RS, SE. 300 país-año, 0 claves duplicadas, HHI sin faltantes. Idéntica a `design-freeze.md:44`. La ventana 2013–2024 no se modificó.

## 7. Muestra de sensibilidad

- **PASS con precisión de especificación.** `06_build_analysis_panel.R:68-69` exige, además de las reglas textuales, completitud >=95 % en las ventanas 2017–2019, 2020–2021 y 2022–2024. Se verificó que, con esta extracción, la lectura literal de `design-freeze.md:50-55` y la implementación en R producen la misma lista de 30 receptores. La ambigüedad se registra aquí; no hay corrección de muestra. `design-freeze.md` estaba bloqueado por otro proceso al intentar añadir la nota, por lo que la precisión queda consignada en este documento.

## 8. Indicadores de resiliencia

- **PASS condicionado.** `primary_resilience_metrics.csv` implementa literalmente `design-freeze.md:100-122`: retención de volumen, ratio posterior, cambio de HHI durante la disrupción y cambio posterior. La sensibilidad por banderas no invierte ningún signo en los 25 receptores (`resilience_flag_sensitivity_summary.csv`).
- `post_volume_ratio` no se denomina "recuperación" cuando el sistema no cayó respecto de 2017–2019. Volumen y composición de orígenes se reportan como dimensiones separadas; COVID-19 se trata como disrupción asociada, nunca como efecto causal identificado.

## 9. Correcciones y registro

- **PASS.** Cuatro correcciones documentadas, sin cambios en la ventana temporal, la métrica principal ni la muestra primaria; la evidencia está en los scripts y salidas citados.

| ID | Corrección | Impacto en resultados |
| --- | --- | --- |
| C1 | Guardia explícita contra agregados `EU`, `EA`, `FZ` en 04/05/06 | Ninguno en la extracción vigente |
| C2 | Descarga corregida en `00_download_eurostat_mobs02.R` (respuesta gzip) | Ninguno; permitió reconstruir el CSV oficial |
| C3 | Scripts 07/08 y diccionarios/codelists oficiales versionados como evidencia | Amplía la trazabilidad |
| C4 | Precisión de la regla de sensibilidad (sección 7) | Ninguno; misma lista de 30 |

No se cambiaron ventana temporal, unidades, métrica principal ni muestra primaria por conveniencia de resultados.

## Conclusión

El panel primario está listo para describir concentración y diversificación **con las salvedades de las secciones 2, 4 y 5 incorporadas al texto**. No está autorizado para inferencia ni redacción definitiva que presente las participaciones como universo completo o las banderas como observaciones regulares. La inferencia causal permanece fuera del alcance del diseño.
