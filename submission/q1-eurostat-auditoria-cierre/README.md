# Cierre de verificación — Piloto Q1 Eurostat `educ_uoe_mobs02`

Carpeta de evidencia que documenta la verificación de las actividades solicitadas para el piloto Q1 (dependencia y diversificación de sistemas europeos de educación superior por origen de estudiantes internacionales, 2013–2024).

## Estado general

| # | Actividad solicitada | Estado | Evidencia principal |
|---|---|---:|---|
| 1 | Contrastar `geo`/`partner` con codelists oficiales; verificar que criterio de 2 letras no incorpore agregados no deseados | **REALIZADO** | `01-codigos-geo-partner.md` |
| 2 | Auditar banderas de observación; distinguir observados, faltantes, confidenciales, provisionales y no aplicables | **REALIZADO** | `02-banderas-observacion.md` |
| 3 | Confirmar que filas para participaciones tienen unidades/definiciones comparables | **REALIZADO** | `03-unidades-denominadores.md` |
| 4 | Comparar totales bilaterales sumados con totales oficiales; documentar diferencias y limitaciones | **REALIZADO** | `04-totales-oficiales.md` |
| 5 | Examinar cómo completitud 95% afecta HHI, entropía y Top-1/3/5 | **REALIZADO** | `05-completitud-sensibilidad.md` |
| 6 | Reproducir selección de 25 receptores primarios con reglas congeladas | **REALIZADO** | `06-muestra-primaria.md` |
| 7 | Verificar que muestra de sensibilidad se genera solo por reglas declaradas | **REALIZADO** | `07-muestra-sensibilidad.md` |
| 8 | Revisar interpretación de indicadores de resiliencia (volumen, composición, pandemia) | **REALIZADO** | `08-resiliencia.md` |
| 9 | Registrar auditoría y correcciones científicas antes de estimar modelos posteriores | **REALIZADO** | `09-registro-auditoria.md` |

## Verificación realizada

- **Fecha de verificación**: 2026-11-30.
- **Repositorio**: `C:\Users\LENOVO\Downloads\movilidad-internacional-unl`
- **Commit de referencia**: `14444b9` — “Auditoría Q1: códigos, banderas, totales y sensibilidad Eurostat” (2026-11-27).
- **Árbol**: limpio en `pilot_q1/` y `docs/audits/0017-q1-eurostat-panel-audit.md` al momento de verificar.
- **Limitación de esta verificación**: no se reejecutaron scripts R en este entorno (sin `Rscript`); la verificación se basó en scripts versionados, salidas CSV, auditoría 0017 y consistencia interna.

## Dictamen

Las 9 actividades solicitadas cuentan con evidencia en el repositorio. El estado científico del panel se mantiene en **REVIEW** según `docs/audits/0017-q1-eurostat-panel-audit.md`: apto para descripción con salvedades de banderas/cobertura; **no autorizado** para inferencia causal ni redacción definitiva que presente participaciones como universo completo u observaciones con bandera como regulares.
