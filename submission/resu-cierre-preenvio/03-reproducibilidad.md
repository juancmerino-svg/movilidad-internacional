# 03. Reproducibilidad: snapshot agregado vs. microdatos originales

## Conclusión

La reproducibilidad **editorial/remota** desde `data/editorial_snapshot/` está correctamente separada de la reproducibilidad **científica completa** desde microdatos originales. No debe afirmarse que el workflow remoto reanalizó microdatos.

## Evidencia en el repositorio

| Elemento | Evidencia | Interpretación correcta |
|---|---|---|
| `data/editorial_snapshot/README.md` | “resultados agregados no identificables... sin subir los microdatos originales”; “no reemplaza los microdatos ni los scripts científicos” | Snapshot = reproducción editorial, no científica completa |
| `.gitignore` | Ignora `/data/raw/*` | Microdatos originales quedan fuera de control de versiones |
| `data/raw/Impacto de Movilidad Internacional.csv` | `git check-ignore -v` confirma ignorado | El microdato original no debe publicarse en GitHub |
| `analysis/90_prepare_editorial_snapshot.R` | Copia tablas agregadas y regenera figura desde snapshot | Pipeline editorial opera sobre agregados |
| `analysis/90_remote_editorial_pipeline.R` | Mensaje final: “PASS EDITORIAL REMOTO... no implica reanálisis de microdatos en GitHub” | Límite explícito de claims |
| `.github/workflows/resu-editorial-render.yml` | Render remoto instala R/Quarto/Python y corre pipeline editorial | Verifica formato/controles/editorialización, no recálculo desde microdato crudo |

## Qué sí se puede afirmar

- El manuscrito de envío puede renderizarse editorialmente a partir de salidas agregadas validadas y controladas.
- Los controles de formato, doble ciego, citas, límites editoriales y estructura DOCX son automatizables en CI sin exponer microdatos.

## Qué NO se debe afirmar

- Que GitHub Actions reprodujo los resultados científicos desde los microdatos originales.
- Que el snapshot agregado equivale a disponibilidad pública de datos de investigación sensibles/identificables.
- Que el PASS editorial remoto sustituye la auditoría local completa sobre datos crudos.

## Condición de mantenimiento

Si cambian datos crudos, reglas M1/M2, filtros, indicadores o resultados cuantitativos:

1. Reejecutar flujo analítico local seguro con microdatos.
2. Regenerar `data/editorial_snapshot/` y salidas agregadas.
3. Actualizar manuscrito, paquete operativo y metadatos.
4. Registrar commit lógico con trazabilidad.
