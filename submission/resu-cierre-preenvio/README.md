# Cierre pre-envío RESU

Carpeta creada para conciliar auditorías previas, registrar evidencia verificable y dejar trazabilidad operativa antes del envío a la *Revista de la Educación Superior* (RESU).

## Alcance realizado

| # | Actividad solicitada | Archivo | Estado |
|---|---|---|---|
| 1 | Conciliar observaciones de auditorías anteriores con la versión editorial más reciente | `01-conciliacion-auditorias.md` | Completado (documental) |
| 2 | Identificar ejecución verificable del último PASS de DOCX/bibliografía/controles editoriales | `02-evidencia-ejecucion.md` | Completado con limitación de entorno |
| 3 | Confirmar que reproducibilidad desde snapshot agregado no se confunde con reproducción científica desde microdatos originales | `03-reproducibilidad.md` | Completado |
| 4 | Verificar que el archivo final para doble ciego no contenga identificadores, metadatos o referencias que revelen autoría | `04-doble-ciego.md` | Completado (inspección paquete DOCX; pendiente revisión visual) |
| 5 | Revalidar instrucciones editoriales vigentes de RESU, incluidas políticas sobre IA, datos y código | `05-revalidacion-resu.md` | Completado (revalidación web 2026-11-30; política IA no localizada) |
| 6 | Comprobar que manuscrito, archivo editable de elementos y metadatos corresponden a la misma versión científica | `06-correspondencia-versiones.md` | Completado con discrepancia de conteo a reconciliar |
| 7 | Registrar aprobación final de los autores antes del envío | `07-aprobacion-autores.md` | Plantilla creada; **pendiente firma/aprobación** |

## Hallazgos clave

- **PASS documental/estructural**: las fuentes de envío, controles de doble ciego, bibliografía y estructura RESU están presentes y son coherentes.
- **Limitación de ejecución local**: en este entorno no se pudo ejecutar `analysis/99_render_article.R` porque no hay `Rscript`/`quarto` disponibles; la evidencia de PASS es por artefactos existentes, inspección DOCX y pipeline definido en código.
- **Discrepancia a reconciliar**: `submission/paquete-operativo-resu.md` declara 8.647 palabras; la extracción XML del `article-resu-submit.docx` actual arrojó 8.596 palabras con el mismo criterio estructural del script `analysis/95_count_rendered_docx.R`. Debe confirmarse con ejecución R/Quarto antes del envío.
- **RESU IA/datos/código**: la revisión pública de RESU (2026-11-30) no mostró una política explícita específica sobre IA generativa; el código de ética sí exige originalidad, cita adecuada, conflicto de interés y responsabilidad sobre datos/resultados. El silencio sobre IA no debe interpretarse como autorización.
- **Bloqueo operativo antes de envío**: falta registrar aprobación final explícita de los tres autores (`07-aprobacion-autores.md`).

## Archivos de referencia inspeccionados

- `docs/audits/0010-scientific-integrity-audit.md`
- `docs/audits/0015-resu-current-submission-requirements.md`
- `docs/decisions/0016-resu-submission-package.md`
- `submission/paquete-operativo-resu.md`
- `analysis/99_render_article.R`
- `data/editorial_snapshot/README.md`
- `manuscript/article-resu-submit.docx`
- `manuscript/article-resu-elements.docx`
- `submission/metadata-resu.md`

## Regla de uso

Esta carpeta es evidencia de cierre pre-envío. No sustituye la ejecución final en un entorno con R/Quarto ni la aprobación explícita de los autores.
