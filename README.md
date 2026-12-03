# Concentración y diversificación de los orígenes de estudiantes internacionales en sistemas receptores europeos

Repositorio reproducible del artículo que describe la composición de los flujos de estudiantes internacionales hacia sistemas receptores europeos entre 2013 y 2024, a partir de los microdatos oficiales de Eurostat UOE `educ_uoe_mobs02`.

## Objeto de estudio

- **Pregunta**: ¿cómo se distribuyen los orígenes de los estudiantes internacionales entre los sistemas receptores europeos y cómo cambió esa composición durante y después de la disrupción de 2020–2021?
- **Unidad de observación**: sistema receptor × país/territorio de origen × año.
- **Ventana temporal**: 2013–2024.
- **Diseño**: descriptivo y no causal. Los cambios temporales se interpretan como asociaciones, no como efectos.

## Datos

Fuente principal: Eurostat UOE `educ_uoe_mobs02`.

Filtros aplicados:

- `unit = NR` (número de personas).
- `sex = T` (ambos sexos).
- `isced11 = ED5-8` (educación terciaria).
- Destinos y orígenes con código de país/territorio de dos letras.
- Exclusión de agregados geográficos (`EU`, `EA`, `FZ`).

Matriz resultante: 39 destinos, 211 orígenes, 2013–2024, sin claves duplicadas. Los valores faltantes no se imputan como cero.

## Diseño y métricas

El diseño está congelado en `pilot_q1/design-freeze.md`.

- **Muestra primaria**: 25 receptores con datos en los 12 años y al menos 95 % de completitud bilateral en cada año (panel balanceado de 300 observaciones).
- **Muestra de sensibilidad**: 30 receptores, generada por reglas explícitas y usada solo como robustez.

Métrica principal:

- **HHI** de concentración de orígenes: suma de las participaciones al cuadrado.

Métricas complementarias:

- Top-1, Top-3 y Top-5 share.
- Número efectivo de orígenes (`1 / HHI`).
- Entropía de Shannon y entropía normalizada.

Ventanas predefinidas:

- Línea base: 2017–2019.
- Disrupción: 2020–2021.
- Periodo posterior: 2022–2024.

Indicadores descriptivos de resiliencia: retención de volumen, ratio posterior, cambio de HHI durante la disrupción y cambio posterior de HHI.

## Estructura del repositorio

- `MOVILIDAD_INTERNACIONA.Rmd` y `.html`: manuscrito Quarto y su versión renderizada.
- `pilot_q1/`: pipeline de descarga, auditoría, construcción del panel y descriptivos (`00`–`09`).
- `pilot_q1/analysis_ready/`: panel y métricas listos para el análisis.
- `pilot_q1/eurostat_deep/`, `pilot_q1/eurostat_definitions/`, `pilot_q1/eurostat_quality/`: salidas de auditoría de códigos, banderas, totales y completitud.
- `pilot_q1/design-freeze.md`: congelación del diseño y reglas contra la búsqueda de especificaciones.
- `pilot_q1/README.md`: bitácora de auditoría de fuentes (UNESCO UIS, OECD UOE y Eurostat UOE).
- `references/`: bibliografía BibTeX y estilo CSL.
- `docs/audits/0017-q1-eurostat-panel-audit.md`: auditoría del panel Q1.
- `submission/q1-eurostat-auditoria-cierre/`: evidencia de cierre de verificación del piloto.

Las carpetas `analysis/`, `manuscript/`, `templates/`, `submission/resu-cierre-preenvio/` y `exborrador_unl/` conservan material de una línea de trabajo anterior y no intervienen en la reproducción de este artículo.

## Requisitos

- R con los paquetes `readr`, `dplyr`, `tidyr`, `stringr`, `tibble`, `xml2` y `knitr`.
- Quarto para renderizar el manuscrito.

## Reproducción

Desde la raíz del repositorio, ejecutar el pipeline del piloto:

```bash
Rscript pilot_q1/00_download_eurostat_mobs02.R
Rscript pilot_q1/03_audit_eurostat_bilateral.R
Rscript pilot_q1/04_audit_eurostat_matrix.R
Rscript pilot_q1/05_audit_eurostat_quality.R
Rscript pilot_q1/06_build_analysis_panel.R
Rscript pilot_q1/07_audit_eurostat_codes_flags.R
Rscript pilot_q1/08_sensitivity_completeness.R
Rscript pilot_q1/09_descriptivos_objetivo1.R
Luego renderizar el artículo:
quarto render MOVILIDAD_INTERNACIONA.Rmd
Los scripts 01_audit_uis_bilateral.R y 02_audit_oecd_bilateral.R documentan las fuentes alternativas evaluadas durante el piloto y no son necesarios para reconstruir el panel principal de Eurostat.
Límites y estado científico
Estado del panel: REVIEW según docs/audits/0017-q1-eurostat-panel-audit.md.
- El panel es reproducible y apto para describir concentración y diversificación.
- Los resultados deben presentarse con salvedades sobre banderas de observación, cobertura bilateral frente a totales oficiales y completitud.
- Las participaciones se interpretan como cuotas dentro de los orígenes observados, no como cuotas del total mundial.
- No se autoriza inferencia causal ni presentar las participaciones como universo completo.
Documentación
- Diseño congelado: pilot_q1/design-freeze.md.
- Auditoría del panel: docs/audits/0017-q1-eurostat-panel-audit.md.
- Bitácora de fuentes y decisiones: pilot_q1/README.md.
- Evidencia de cierre: submission/q1-eurostat-auditoria-cierre/.
