# 06. Muestra primaria de 25 receptores

## Actividad solicitada
Reproducir la selección de los 25 receptores de la muestra primaria, manteniendo las reglas previamente congeladas.

## Estado
**REALIZADO / PASS**.

## Evidencia

- Regla congelada: `pilot_q1/design-freeze.md` §3.
- Implementación: `pilot_q1/06_build_analysis_panel.R`.
- Salidas: `pilot_q1/analysis_ready/sample_rules.csv`, `pilot_q1/analysis_ready/primary_destinations.csv`, `pilot_q1/analysis_ready/primary_country_year_metrics.csv`.
- Auditoría 0017 §6.

## Reglas congeladas (no modificadas)

Un receptor entra en la muestra primaria si:
1. Tiene datos en los 12 años 2013–2024.
2. En cada año tiene valores no faltantes para al menos 95% de los 211 orígenes país/territorio.

## Resultado reproducido

25 destinos, 300 país-año, 0 claves duplicadas, HHI sin faltantes:

`AT, BE, BG, CH, CY, CZ, DK, EE, FI, FR, HR, HU, IE, IS, LT, LU, LV, MK, MT, NO, PL, PT, RO, RS, SE`

## Controles

- `length(primary_destinations) == 25`
- `nrow(primary_country_year_metrics) == 25 * 12 == 300`
- Sin HHI faltante en panel primario.
- Coincide con lista congelada en `design-freeze.md`.

Auditoría 0017 §6: **PASS**.
