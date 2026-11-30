# 06. Correspondencia de versiones

## Objetivo

Comprobar que manuscrito ciego, archivo editable de elementos y metadatos pertenecen a la misma versión científica.

## Evidencia

| Artefacto | Rol | Fecha | Resultado |
|---|---|---:|---|
| `manuscript/article-resu-submit.qmd` | Fuente manuscrito envío | 2026-09-05 09:42:08 | Título y estructura RESU |
| `manuscript/article-resu-elements.qmd` / `.docx` | Archivo adicional editable | .qmd 2026-09-02; .docx 2026-09-04 15:36:56 | 4 tablas + 1 figura, editable |
| `manuscript/article-resu-submit.docx` | Manuscrito ciego principal | 2026-09-04 15:35:40 | 4 tablas científicas top-level, 1 figura, 8596 palabras XML |
| `submission/metadata-resu.md` | Metadatos no ciegos | 2026-09-05 09:42:08 | Título, autores, ORCID, correos, declaraciones |
| `submission/paquete-operativo-resu.md` | Paquete operativo no ciego | 2026-09-05 09:42:08 | Título, resumen, keywords, controles, archivos |

## Comprobaciones

- **Título**: coincide en submit QMD, metadata y paquete operativo.
- **Autores/orden**: solo en metadata/paquete; ausentes del DOCX ciego. Orden: 1) Ordóñez Yaguache (correspondencia), 2) Jiménez Villavicencio, 3) Jaramillo Castillo.
- **Resumen/abstract/keywords**: presentes en `resumen-draft.qmd` y reproducidos en paquete operativo.
- **Elementos**: submit DOCX contiene 4 tablas científicas y 1 figura; elements DOCX es archivo adicional editable.
- **Sección/archivos OJS**: paquete operativo indica sección Artículos, archivo principal ciego y archivo adicional editable.

## Discrepancias / acciones

| Ítem | Observación | Riesgo | Acción |
|---|---|---|---|
| Conteo de palabras | Paquete operativo declara 8647; extracción XML local da 8596 | Bajo-medio: inconsistencia documental | Reejecutar `analysis/95_count_rendered_docx.R` en R y actualizar paquete/metadata |
| Fecha de render | DOCX 2026-09-04, metadata/paquete 2026-09-05 | Bajo: puede ser edición de metadatos posterior | Confirmar que no hubo cambio científico tras render; si hubo, regenerar DOCX |
| Aprobación autores | No registrada | Alto para envío | Completar `07-aprobacion-autores.md` |

## Dictamen

**Correspondencia sustancial PASS**, sujeta a reconciliar conteo de palabras y registrar aprobación final de autores.
