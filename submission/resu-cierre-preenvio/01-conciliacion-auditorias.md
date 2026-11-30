# 01. Conciliación de auditorías previas

## Resumen

| Auditoría/decisión | Fecha en archivo | Estado declarado | Hallazgos/bloqueos previos | Estado actual observado | Evidencia actual | Acción |
|---|---|---|---:|---|---|---|
| `docs/audits/0010-scientific-integrity-audit.md` | 2026-09-02 | REVIEW / NO SUBMISSION READY | Render HTML/DOCX pendiente; verificación visual; anonimización automática completa; auditoría final referencia por referencia; extensión/formato RESU; decisión final autores | Mayormente conciliado en artefactos; falta ejecución integral verificable reciente y aprobación de autores | `analysis/99_render_article.R`, DOCX generados 2026-09-04, inspección DOCX ciego, `submission/paquete-operativo-resu.md` | Mantener en **REVIEW** hasta ejecutar pipeline en R/Quarto y registrar aprobación |
| `docs/audits/0015-resu-current-submission-requirements.md` | 2026-09-02 | PASS estructural / REVIEW | Conteo final DOCX; formato 12 pt/interlineado; cuadros/figura al final + editable; política IA pública no localizada; doble ciego pendiente comprobación final | Requisitos estructurales presentes; doble ciego DOCX verificado por inspección; política IA sigue sin localizarse en páginas públicas RESU al 2026-11-30 | DOCX submit/elements, `analysis/94_postprocess_resu_docx.py`, búsqueda web RESU 2026-11-30 | Mantener política IA como **REVIEW declarable**; confirmar conteo con render final |
| `docs/decisions/0016-resu-submission-package.md` | Sin fecha ISO, PASS provisional | PASS provisional | Pendiente render y revisión visual local | Decisión implementada: existen versión trabajo, submit y elements; plantilla y postproceso definidos | `manuscript/article-resu-submit.qmd`, `article-resu-elements.qmd`, `templates/resu-reference.docx` esperado por pipeline, `analysis/91_build_resu_submission.R` | Cerrar como **PASS** tras render integral y revisión visual |
| `submission/paquete-operativo-resu.md` | Snapshot operativo | SUBMISSION READY | Declara controles PASS, incl. 8647 palabras y doble ciego | Mayoría consistente; discrepancia de conteo 8647 vs 8596 por extracción XML; no hay acta de aprobación autores | Inspección DOCX local 2026-11-30 | Tratar como **borrador operativo** hasta reconciliar conteo y aprobación |

## Conciliación por observación

### 1. Render DOCX/bibliografía/controles
- **Antes**: 0010 exigía ejecutar `source("analysis/99_render_article.R")` con PASS.
- **Ahora**: existe pipeline completo en código y DOCX de envío generados (2026-09-04). No se pudo reejecutar en este entorno por ausencia de Rscript/Quarto.
- **Estado**: **Evidencia parcial/verificable por artefactos**, no por ejecución reciente local.

### 2. Anonimización / doble ciego
- **Antes**: 0010 y 0015 pedían completar anonimización y comprobación final.
- **Ahora**: fuentes y DOCX inspeccionados sin identificadores de autoría, ORCID, correos, UNL, repo; `core.xml` sin creator; sin comentarios/track changes.
- **Estado**: **PASS técnico por inspección de paquete**; pendiente revisión visual en Word/LibreOffice.

### 3. Auditoría de referencias
- **Antes**: 0010 pedía auditoría final referencia por referencia.
- **Ahora**: 61 citas únicas en fuentes de envío, 61 entradas BibTeX, 0 faltantes; `analysis/97_reference_inventory.R` exige consistencia y bloquea duplicados/DOI duplicados.
- **Estado**: **PASS estructural**. La correspondencia fina afirmación-fuente sigue requiriendo revisión humana experta.

### 4. Extensión y formato RESU
- **Antes**: 0015 marcaba revisión de conteo final DOCX, formato Word, ubicación de cuadros/figura y archivo editable.
- **Ahora**: existen submit/elements; postproceso controla tablas/figura/sangría francesa/metadatos; plantilla referencia define Times 12 pt e interlineado sencillo.
- **Estado**: **PASS estructural con discrepancia de conteo**. Paquete dice 8647; conteo XML local dio 8596. Confirmar con `analysis/95_count_rendered_docx.R` en R.

### 5. Política IA / datos / código
- **Antes**: 0015 no localizó política pública explícita de IA; recomendó no interpretar silencio como autorización.
- **Ahora**: revalidación web 2026-11-30 sigue sin localizar política específica de IA generativa en páginas RESU revisadas. Código de ética sí cubre originalidad, conflicto de interés, cita de datos/fuentes y responsabilidad del autor.
- **Estado**: **REVIEW**. Debe declararse uso de IA solo si el sistema OJS lo solicita y con transparencia.

### 6. Aprobación final de autores
- **Antes**: 0010 incluía decisión final de autores.
- **Ahora**: no existe registro en repo.
- **Estado**: **BLOCK operativo**. Se crea plantilla `07-aprobacion-autores.md`.
