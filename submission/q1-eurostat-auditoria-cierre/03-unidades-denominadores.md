# 03. Unidades y denominadores comparables

## Actividad solicitada
Confirmar que las filas consideradas para calcular participaciones tienen unidades y definiciones comparables.

## Estado
**REALIZADO / PASS**.

## Evidencia

- Scripts: `pilot_q1/04_audit_eurostat_matrix.R`, `05_audit_eurostat_quality.R`, `06_build_analysis_panel.R`, `07_audit_eurostat_codes_flags.R`, `08_sensitivity_completeness.R`.
- Auditoría: `docs/audits/0017-q1-eurostat-panel-audit.md`, §3.

## Filtros aplicados (consistentes en scripts)

- `unit = NR` (número de personas).
- `sex = T` (ambos sexos).
- `isced11 = ED5-8` (educación terciaria).
- Ventana: `2013–2024`.
- Destinos/orígenes: códigos de dos letras, excluyendo agregados `EU, EA, FZ`.
- Agregados excluidos de la matriz: `WRL_X_REP`, `NSP`, `EU27_2020` y otros no bilaterales por diseño.

## Denominador de participaciones

En `06_build_analysis_panel.R:81-85`:

- `total_students = sum(value, na.rm=TRUE)` por destino-año.
- `share = value / total_students` solo si `total_students > 0`.
- Se usan filas no faltantes y no negativas (`filter(!is.na(value), value >= 0)`).
- **Faltantes no se convierten en cero**.

## Implicación

HHI, entropía y Top-k son condicionales al conjunto observado de orígenes con valor en ese destino-año, no al universo teórico de 211 orígenes. Esto debe declararse en redacción/resultados. Auditoría 0017 §3: **PASS**.
