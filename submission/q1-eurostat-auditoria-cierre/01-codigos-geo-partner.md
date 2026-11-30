# 01. Códigos `geo` y `partner` vs. codelists oficiales

## Actividad solicitada
Contrastar los códigos `geo` y `partner` con las listas oficiales de países, territorios y agregados de Eurostat. Verificar que el criterio de códigos de dos letras no incorpore categorías no deseadas.

## Estado
**REALIZADO**.

## Evidencia

- Script: `pilot_q1/07_audit_eurostat_codes_flags.R`.
- Fuente/registro: `pilot_q1/eurostat_definitions/source_registry.csv` — Eurostat SDMX 2.1, dataset `EDUC_UOE_MOBS02`, dataflow 1.0, DSD 58.0, extracción 2026-11-27, MD5 `92c75d0c764b700508dba6284242a047`.
- Codelists oficiales: `GEO/29.0`, `PARTNER/31.4`, `OBS_FLAG/1.39`, `CONF_STATUS/1.2`.
- Clasificación: `pilot_q1/eurostat_definitions/code_classification.csv`.
- Resumen: `pilot_q1/eurostat_definitions/code_audit_summary.csv`.

## Resultado clave

| Dimensión | Codelist | 2 letras codelist | Agregados 2 letras | 2 letras en extracto | Agregados 2 letras en extracto | En matriz |
|---|---:|---:|---:|---:|---:|---:|
| geo | 4292 | 253 | 3 | 39 | 0 | 39 |
| partner | 488 | 250 | 3 | 211 | 0 | 211 |

Agregados de dos letras identificados y excluidos explícitamente: `EU`, `EA`, `FZ` (Unión Europea, eurozona, Zona Franco). No aparecen en la extracción analítica vigente.

## Guardia implementada

Los scripts `pilot_q1/04_audit_eurostat_matrix.R`, `05_audit_eurostat_quality.R` y `06_build_analysis_panel.R` excluyen explícitamente `EU, EA, FZ`, además del filtro de dos letras. La muestra y métricas no cambian; se evita incorporación accidental en revisiones futuras.

## Salvedades documentadas

- Se conservan territorios (`HK, MO, XK, CW, SX, KY, TC, VG, CK, NU, TK, GI`) y códigos Eurostat no ISO (`EL` Grecia, `UK` Reino Unido), coherentes con la definición congelada “país/territorio de origen”.
- `XK` (Kosovo*) no es código ISO 3166-1 oficial; debe declararse en redacción.
- Auditoría 0017 §1: **PASS técnico / REVIEW interpretativo**.
