# 04. Verificación de doble ciego

## Alcance

Verificación del archivo final de envío: `manuscript/article-resu-submit.docx`. Se inspeccionó el paquete DOCX (XML interno) y las fuentes del manuscrito de envío.

## Controles realizados

| Control | Método | Resultado | Evidencia |
|---|---|---|---|
| Autor en metadatos core | `docProps/core.xml` | PASS | `dc:creator` vacío |
| Último modificador | `docProps/core.xml` | PASS | `cp:lastModifiedBy` no presente / vacío |
| Company/Manager | `docProps/app.xml` | PASS | vacíos |
| Comentarios | `word/comments.xml` + anclajes | PASS | sin comentarios/anclajes |
| Cambios controlados | `w:ins` / `w:del` | PASS | 0 / 0 |
| Identificadores autores | búsqueda en XML | PASS | sin nombres, correos, ORCID |
| Identificador institucional | búsqueda en XML | PASS | sin “Universidad Nacional de Loja”, sin `UNL` |
| Identificadores repo/dashboard | búsqueda en XML | PASS | sin `movilidad-internacional-unl`, sin URL dashboard |
| Fuentes de envío ciegas | `analysis/99_render_article.R` define patrones prohibidos | PASS por diseño | patrones incluyen UNL, repo, dashboard, usuario |
| Postproceso DOCX | `analysis/94_postprocess_resu_docx.py` | PASS por diseño | audita metadatos, cambios, comentarios, identidad |

## Patrones buscados

`Universidad Nacional de Loja`, `UNL`, `Ordóñez/Ordonez`, `Jiménez/Jimenez`, `Jaramillo`, correos institucionales, ORCID de autores, `movilidad-internacional-unl`, `josevicente1980`, URL dashboard.

## Limitaciones

- La inspección fue a nivel paquete XML; no reemplaza revisión visual final en Word/LibreOffice.
- Antes de cargar a OJS, revisar: propiedades del archivo en Windows, encabezados/pies, campos, notas, portada, nombre de archivo sugerido por el sistema y vista previa OJS.
- `submission/paquete-operativo-resu.md` y `submission/metadata-resu.md` contienen datos identificadores por diseño; **no** deben subirse como manuscrito ciego ni mezclarse en el DOCX de arbitraje.

## Dictamen

**PASS técnico (paquete DOCX).** Pendiente **revisión visual humana** previa al envío.
