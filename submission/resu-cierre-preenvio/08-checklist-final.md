# 08. Checklist operativo final

## Controles previos al envío

| Control | Estado | Responsable | Evidencia |
|---|---:|---|---|
| Reejecutar `analysis/99_render_article.R` en entorno con R/Quarto/Python | PENDIENTE | Equipo técnico | log de ejecución |
| Reconciliar conteo de palabras (8647 declarado vs 8596 XML local) | PENDIENTE | Equipo técnico | salida `95_count_rendered_docx.R` |
| Revisar visualmente `article-resu-submit.docx` en Word/LibreOffice | PENDIENTE | Autoría | checklist firmado |
| Revisar visualmente `article-resu-elements.docx` | PENDIENTE | Autoría | checklist firmado |
| Confirmar política vigente RESU/OJS el día de envío (IA, datos, código) | PENDIENTE | Correspondencia | captura/PDF |
| Confirmar que plataforma OJS RESU está recibiendo envíos | PENDIENTE | Correspondencia | captura/PDF |
| Completar aprobación final de autores | PENDIENTE | Todos los autores | `07-aprobacion-autores.md` |
| Verificar metadatos OJS contra `submission/metadata-resu.md` | PENDIENTE | Correspondencia | captura OJS |
| Cargar solo archivos ciegos/editables apropiados | PENDIENTE | Correspondencia | captura OJS |

## No subir como manuscrito ciego

- `submission/metadata-resu.md`
- `submission/paquete-operativo-resu.md`
- `submission/resu-cierre-preenvio/*`
- cualquier archivo con nombres, correos, ORCID, afiliaciones o rutas internas sensibles
