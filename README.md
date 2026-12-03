# Movilidad internacional UNL

Repositorio reproducible del proyecto sobre experiencias internacionales y su transferencia hacia capacidades institucionales en la Universidad Nacional de Loja (UNL). Incluye el manuscrito para la *Revista de la Educación Superior* (RESU) y un piloto metodológico Q1 basado en Eurostat UOE.

## Líneas de trabajo

- **Artículo RESU**: estudio de caso cuantitativo y descriptivo sobre resultados reportados de experiencias internacionales y brechas de transferencia institucional en la UNL.
- **Piloto Q1 Eurostat**: auditoría y panel de dependencia, diversificación y resiliencia de sistemas europeos de educación superior según el origen de sus estudiantes internacionales (2013–2024).

## Manuscritos

- **Artículo RESU**: *Experiencias internacionales y resultados institucionales reportados: evidencia de una universidad pública ecuatoriana*. Título de trabajo: *De la experiencia internacional a la capacidad institucional*.
- **Artículo Q1 Eurostat**: *Concentración y diversificación de los orígenes de estudiantes internacionales en sistemas receptores europeos*, a partir de `MOVILIDAD_INTERNACIONA.Rmd`.

El proyecto incluye además un **piloto Q1** de auditoría y factibilidad de fuentes oficiales (UNESCO UIS, OECD UOE y Eurostat UOE), documentado en `pilot_q1/`.

## Principios de trabajo

- Reproducibilidad y trazabilidad desde los datos hasta el manuscrito.
- Microdatos originales fuera del control de versiones.
- Resultados generados automáticamente desde R, Python y Quarto.
- Decisiones metodológicas registradas en `docs/decisions/` y auditorías en `docs/audits/`.
- No se realizan afirmaciones causales con los diseños actuales.
- M1 reproduce la lógica institucional del dashboard; M2 es una muestra analítica internacional confirmada todavía provisional.

## Estructura del repositorio

- `.github/workflows/`: render editorial remoto de RESU y flujos del piloto Q1.
- `analysis/`: scripts R y Python de auditoría, preparación, resultados y construcción del manuscrito.
- `data/context/`: contexto institucional agregado.
- `data/editorial_snapshot/`: resultados agregados no identificables para el render editorial remoto.
- `data/processed/`: salidas intermedias derivadas de los microdatos, ignoradas por Git.
- `data/raw/`: microdatos originales locales, ignorados por Git.
- `docs/`: arquitectura del artículo, estrategia editorial, decisiones metodológicas y auditorías.
- `manuscript/`: fuentes Quarto y borradores del manuscrito RESU.
- `media/`: figuras del manuscrito.
- `outputs/audit/`: inventarios y auditorías de citas y bibliografía.
- `outputs/figures/`, `outputs/tables/`: salidas reproducibles, ignoradas salvo archivos de estructura.
- `pilot_q1/`: scripts, auditorías y salidas del piloto Eurostat UOE `educ_uoe_mobs02`.
- `references/`: bibliografía BibTeX y estilo CSL adaptado.
- `submission/`: paquetes operativos y cierres de verificación para RESU y Q1.
- `templates/`: plantilla Word de referencia para el render RESU.
- `MOVILIDAD_INTERNACIONA.Rmd` y `.html`: manuscrito Q1 Eurostat y su versión renderizada.
- `movilidad-internacional-unl.Rproj`, `_quarto.yml`: configuración del proyecto R/Quarto.

Material local privado o archivado (`data/raw/`, `local-private/`, `exborrador_unl/`, `_freeze/`, `.quarto/`) no forma parte del contenido versionado.

## Requisitos

- R (con `knitr` y `rmarkdown`) y Quarto.
- Python 3.12 con `python-docx` y `lxml` para el postprocesamiento de Word.

Instalación de dependencias de Python:

```bash
python -m pip install python-docx lxml
```

## Reproducción

### 1. Manuscrito RESU (local, con microdatos)

Requiere el archivo local `data/raw/Impacto de Movilidad Internacional.csv`, que no se versiona por contener identificadores directos. Desde la raíz del repositorio:

```bash
Rscript analysis/99_render_article.R
```

El script audita datos, sensibilidad, resultados, bibliografía, doble ciego y límites editoriales, y genera:

- `manuscript/article-resu.html` y `manuscript/article-resu.docx` (versión científica de trabajo).
- `manuscript/article-resu-submit.docx` y `manuscript/article-resu-elements.docx` (versión de envío RESU y elementos editables).

### 2. Artículo Q1 Eurostat

El manuscrito `MOVILIDAD_INTERNACIONA.Rmd` se alimenta de `pilot_q1/analysis_ready/primary_country_year_metrics.csv`. Primero se construyen el panel y las métricas del piloto:

```bash
Rscript pilot_q1/00_download_eurostat_mobs02.R
Rscript pilot_q1/06_build_analysis_panel.R
Rscript pilot_q1/09_descriptivos_objetivo1.R
```

Luego se renderiza el artículo:

```bash
quarto render MOVILIDAD_INTERNACIONA.Rmd
```

### 3. Render editorial remoto de RESU (sin microdatos)

El workflow `RESU editorial render` (`.github/workflows/resu-editorial-render.yml`) reconstruye la versión editorial a partir de `data/editorial_snapshot/` y sube los DOCX como artefactos. Se ejecuta manualmente o al modificar manuscrito, referencias, snapshot o scripts editoriales.

Este flujo acredita **reproducción editorial desde un snapshot agregado validado**, no una reproducción científica completa desde microdatos originales.

## Datos y privacidad

- Los microdatos originales permanecen en `data/raw/` y están excluidos de Git.
- Solo se versionan resultados agregados no identificables, como los de `data/editorial_snapshot/`.
- Si cambian los datos, las reglas M1/M2 o cualquier resultado cuantitativo, el snapshot debe regenerarse mediante una ejecución local segura y actualizarse en un commit específico.

## Estado científico

- **RESU**: el paquete editorial y los controles preenvío están documentados en `submission/paquete-operativo-resu.md`. Según `submission/resu-cierre-preenvio/`, queda pendiente registrar la aprobación final de los autores antes del envío. El manuscrito se mantiene descriptivo y sin inferencia causal.
- **Q1 Eurostat**: estado **REVIEW** según `docs/audits/0017-q1-eurostat-panel-audit.md`. El panel primario es reproducible y apto para describir concentración y diversificación con salvedades de banderas de observación, cobertura bilateral y completitud; no está autorizado para inferencia causal ni para presentar las participaciones como universo completo.

## Documentación y trazabilidad

- Arquitectura del artículo: `docs/article-architecture.md`.
- Estrategia editorial: `docs/journal-strategy.md`.
- Decisiones metodológicas: `docs/decisions/`.
- Auditorías científicas y editoriales: `docs/audits/`.
- Diseño y auditorías del piloto: `pilot_q1/README.md`, `pilot_q1/design-freeze.md`.
- Cierres de verificación: `submission/q1-eurostat-auditoria-cierre/` y `submission/resu-cierre-preenvio/`.
