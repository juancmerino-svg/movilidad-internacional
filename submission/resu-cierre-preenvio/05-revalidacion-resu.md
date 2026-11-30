# 05. Revalidación de instrucciones editoriales RESU

Fecha de revalidación web: 2026-11-30. Verificar nuevamente en la fecha real de envío; RESU/OJS puede actualizar políticas.

## Fuentes consultadas

| Fuente | URL | Observación relevante |
|---|---|---|
| Instrucciones a autores (SciELO/RESU) | https://www.scielo.org.mx/revistas/resu/einstruc.htm | Artículos hasta 9000 palabras incl. cuadros y referencias; resumen/abstract <=100; 5 palabras clave/keywords; Word; tablas/figuras al final; archivo editable; doble ciego; APA adaptado; envío por correo/OJS según página |
| Código de ética RESU | https://resu.anuies.mx/ojs/index.php/resu/codigoetica | Originalidad; no envío simultáneo; conflicto de interés en publicación de datos y resultados; citar fuentes de datos/figuras/documentos; anonimato doble ciego; autorización para materiales no publicados |
| Sobre la revista | https://resu.anuies.mx/ojs/index.php/resu/about | Encaje temático: educación superior, planeación, evaluación, gestión, apertura internacional |
| Información para autores (beta/inglés) | http://resu-beta.anuies.mx/informacion-para-colaboradores/?lang=en | Repite requisitos formales: 9000 palabras, 100 palabras resumen, 5 keywords, tablas/figuras al final, archivo editable, doble ciego |
| Aviso OJS | https://resu.anuies.mx/ojs/index.php/resu | Aviso 2026-10-05 indica cierre temporal de plataforma OJS por temas técnicos; confirmar estado antes de enviar |

## Matriz de cumplimiento

| Requisito | Estado | Evidencia | Acción |
|---|---|---|---|
| Originalidad / no simultáneo | PASS declarado | `metadata-resu.md`, `paquete-operativo-resu.md` | Confirmar declaración final en OJS |
| Word compatible | PASS | `article-resu-submit.docx`, `article-resu-elements.docx` | Revisión visual |
| <= 9000 palabras incl. cuadros/referencias | PASS con discrepancia | Paquete: 8647; conteo XML local: 8596 | Reconciliar con conteo oficial R y actualizar paquete |
| Resumen/abstract <=100 palabras | PASS | paquete operativo: 97/85 | Mantener |
| 5 palabras clave ES/EN | PASS | paquete operativo y fuentes | Mantener |
| APA adaptado RESU | PASS estructural | CSL/refs en repo, paquete declara PASS | Revisar DOCX final |
| Referencias ordenadas / sangría francesa / nombres completos | PASS declarado | `analysis/94_postprocess_resu_docx.py` | Revisar DOCX final |
| Cuadros/figura al final + marcadores | PASS | versión submit separada | Revisar visualmente |
| Archivo editable adicional | PASS | `article-resu-elements.docx` | Cargar en OJS |
| Doble ciego | PASS técnico | inspección DOCX XML | Revisión visual/GUI |
| Encaje temático | PASS | manuscrito sobre movilidad/internacionalización/evaluación | Mantener |
| Conflictos de interés | PASS declarado | metadata/paquete | Confirmar en OJS |
| Datos/fuentes | PASS parcial | código de ética exige citar fuentes de datos/figuras/documentos; repo separa microdatos | Incluir nota de disponibilidad/acceso a datos según corresponda; no exponer microdatos sensibles |
| Código/scripts | REVIEW | no se localizó política RESU pública específica de código; transparencia es compatible con ética | No incluir enlaces identificadores en versión ciega; si OJS pide disponibilidad, usar declaración anonimizada o diferida |
| IA generativa | REVIEW | no se localizó política pública explícita RESU sobre IA generativa al 2026-11-30 | No asumir autorización; declarar uso de IA de forma transparente si el sistema/editor lo solicita; autores responsables del contenido |

## Política de IA: criterio prudente

- **No localizada** política pública específica de RESU sobre IA generativa en las páginas revisadas el 2026-11-30.
- **No interpretar como autorización**. Tampoco como prohibición.
- Si se usó IA para apoyo editorial/búsqueda/estructuración/auditoría: documentar herramienta, propósito, alcance, verificación humana, y responsabilidad final de autores; no delegar decisiones científicas ni verificación de referencias.
- No cargar manuscritos confidenciales/identificables a servicios externos sin control; mantener microdatos fuera de herramientas públicas.

## Acciones antes de envío

1. Revisar OJS RESU activo/cerrado y canal de recepción vigente.
2. Capturar pantalla o PDF de las instrucciones vigentes el día de envío.
3. Reconciliar conteo de palabras en entorno R/Quarto.
4. Confirmar si OJS solicita declaración de IA, datos, código o contribución autoral.
