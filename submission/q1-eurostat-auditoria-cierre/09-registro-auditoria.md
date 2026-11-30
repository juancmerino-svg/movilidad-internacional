# 09. Registro de auditoría y correcciones científicas

## Actividad solicitada
Registrar la auditoría y cualquier corrección científica justificada antes de estimar modelos posteriores.

## Estado
**REALIZADO**.

## Registro principal

- Auditoría: `docs/audits/0017-q1-eurostat-panel-audit.md` (fecha 2026-11-27, estado **REVIEW**).
- Commit: `14444b9` — “Auditoría Q1: códigos, banderas, totales y sensibilidad Eurostat”.
- Fuente: extracción propia Eurostat SDMX 2.1, `EDUC_UOE_MOBS02`, MD5 `92c75d0c764b700508dba6284242a047`, codelists GEO 29.0 / PARTNER 31.4 / OBS_FLAG 1.39 / CONF_STATUS 1.2.

## Correcciones documentadas (C1–C4)

| ID | Corrección | Impacto en resultados |
|---|---|---|
| C1 | Guardia explícita contra agregados `EU, EA, FZ` en `04/05/06` | Ninguno en extracción vigente; previene contaminación futura |
| C2 | Descarga corregida en `00_download_eurostat_mobs02.R` (respuesta gzip) | Ninguno; permitió reconstruir CSV oficial |
| C3 | Scripts 07/08 y diccionarios/codelists oficiales versionados como evidencia | Amplía trazabilidad |
| C4 | Precisión de regla de sensibilidad (ventanas con completitud >=95%) documentada en auditoría 0017 §7 | Ninguno; misma lista de 30 |

## Cambios no realizados (por diseño)

- No se cambió ventana temporal 2013–2024.
- No se cambió unidad/definición (`NR, T, ED5-8`).
- No se cambió métrica principal (HHI).
- No se cambió muestra primaria de 25.
- No se imputaron faltantes como cero.
- No se introdujo inferencia causal.

## Condición previa a modelado/redacción definitiva

Antes de estimar modelos posteriores o redactar resultados definitivos:

1. Incorporar salvedades de banderas (§2 auditoría), cobertura/totales oficiales (§4) y completitud/sensibilidad Top-k (§5).
2. No presentar participaciones como universo completo ni observaciones con bandera como regulares.
3. No usar lenguaje causal; tratar COVID-19 como disrupción asociada.
4. Mantener la muestra primaria congelada y usar sensibilidad solo por reglas declaradas.
