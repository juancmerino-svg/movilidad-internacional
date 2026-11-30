# 02. Evidencia de ejecución verificable

## Entorno de verificación (2026-11-30)

- Repositorio: `C:\Users\LENOVO\Downloads\movilidad-internacional-unl`
- Rama: `main...origin/main`
- Herramientas disponibles: `python.exe`/`python3.exe` (alias Windows Store, no ejecutables funcionales en esta sesión), sin `Rscript`, sin `quarto`.
- Implicación: **no se pudo reejecutar** `analysis/99_render_article.R` ni el render Quarto/DOCX en este entorno.

## Cadena de ejecución definida por el proyecto

`analysis/99_render_article.R` define la ejecución verificable esperada:

1. Auditoría de datos (`00_audit_data.R`)
2. Sensibilidad descriptiva (`02_descriptive_sensitivity.R`)
3. Resultados núcleo (`03_results_core.R`)
4. Inventario bibliográfico (`97_reference_inventory.R`)
5. Auditoría de citas usadas vs BibTeX
6. Auditoría de doble ciego en fuentes
7. Auditoría editorial resumen/abstract
8. Límites editoriales previos (`98_editorial_limits.R`)
9. Render Quarto HTML/DOCX de versión de trabajo
10. Conteo DOCX de trabajo (`95_count_rendered_docx.R`)
11. Construcción de archivos de envío (`91_build_resu_submission.R`)
12. Conteo DOCX de envío

`analysis/91_build_resu_submission.R` además genera plantilla de referencia, renderiza submit/elements y ejecuta `analysis/94_postprocess_resu_docx.py`.

## Evidencia disponible

| Evidencia | Tipo | Fecha/valor observado | Resultado | Limitación |
|---|---|---|---|---|
| `manuscript/article-resu-submit.docx` | Artefacto DOCX | 2026-09-04 15:35:40, 64167 B | Presente | No prueba ejecución reciente; prueba existencia de salida |
| `manuscript/article-resu-elements.docx` | Artefacto DOCX | 2026-09-04 15:36:56, 37258 B | Presente | Ídem |
| `analysis/94_postprocess_resu_docx.py` | Control automatizado | Inspección estática | Define auditorías de DOI `.X`, tablas, figura, metadatos, comentarios, track changes, identificadores | No ejecutado ahora |
| Inspección `docProps/core.xml` submit | Verificación directa | `dc:creator` vacío, título presente | PASS doble ciego básico | No cubre todos los metadatos extendidos visibles en GUI |
| `docProps/app.xml` submit | Verificación directa | Company/Manager vacíos | PASS | — |
| `word/comments.xml` submit | Verificación directa | Sin comentarios | PASS | — |
| `word/document.xml` submit | Verificación directa | `w:ins=0`, `w:del=0`, comment ranges=0 | PASS | — |
| Búsqueda identificadores en DOCX XML | Verificación directa | Sin autores, ORCID, correos, UNL, repo | PASS | Revisión visual recomendada |
| Citas/BibTeX (fuentes envío) | Conteo directo | 61 citas únicas / 61 claves BibTeX / 0 faltantes | PASS estructural | No sustituye auditoría semántica referencia-afirmación |
| Conteo DOCX por extracción XML | Conteo directo | 8596 palabras (submit), 293 (elements) | Dentro de 9000 | Difiere de 8647 reportado en `submission/paquete-operativo-resu.md` |
| `.github/workflows/resu-editorial-render.yml` | Pipeline CI editorial | Presente | PASS potencial de render editorial desde snapshot | No prueba reanálisis de microdatos; requiere ejecución en GitHub |

## Comandos/evidencias ejecutadas en esta sesión

```powershell
Get-Command Rscript, quarto, R, py, python, python3
# Resultado: no Rscript/quarto funcionales; aliases python de Windows Store

# Conteo XML tipo 95_count_rendered_docx.R (PowerShell equivalente estructural)
# article-resu-submit.docx -> 8596
# article-resu-elements.docx -> 293

# Inspección DOCX
# core.xml: dc:creator vacío
# app.xml: Company/Manager vacíos
# comments.xml: sin comentarios
# document.xml: ins=0 del=0 comment ranges=0
# búsqueda identificadores: sin hits
```

## Conclusión

- **PASS verificable por artefactos y controles estáticos**: archivos de envío existen, estructura y controles de doble ciego en paquete DOCX pasan inspección directa.
- **NO PASS por ejecución integral reciente**: falta correr `analysis/99_render_article.R` en un entorno con R, Quarto y Python/docx.
- **Acción requerida**: ejecutar en entorno completo y adjuntar log/salida; si el conteo oficial difiere, actualizar `submission/paquete-operativo-resu.md` y `docs/decisions/0016-resu-submission-package.md` según corresponda.
