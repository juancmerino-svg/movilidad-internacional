# 07. Muestra de sensibilidad

## Actividad solicitada
Verificar que la muestra de sensibilidad se genera exclusivamente mediante las reglas declaradas.

## Estado
**REALIZADO / PASS con precisión de especificación**.

## Evidencia

- Regla declarada: `pilot_q1/design-freeze.md` §4.
- Implementación: `pilot_q1/06_build_analysis_panel.R:57-69`.
- Salidas: `pilot_q1/analysis_ready/sample_rules.csv`, `pilot_q1/analysis_ready/sensitivity_destinations.csv`, `pilot_q1/analysis_ready/sensitivity_country_year_metrics.csv`.
- Auditoría 0017 §7.

## Reglas declaradas

Un receptor entra en sensibilidad si:
1. Tiene al menos 10 de 12 años.
2. Presenta >=95% de completitud bilateral en al menos 10 años.
3. Dispone de al menos 2 de 3 años de línea base 2017–2019.
4. Dispone de ambos años 2020–2021.
5. Dispone de al menos 2 de 3 años 2022–2024.

## Resultado

30 destinos: `AT,BE,BG,CH,CY,CZ,DK,EE,EL,ES,FI,FR,HR,HU,IE,IS,IT,LT,LU,LV,MK,MT,NO,PL,PT,RO,RS,SE,SK,TR`.

## Precisión registrada

La implementación en R exige además completitud >=95% dentro de las ventanas 2017–2019, 2020–2021 y 2022–2024 (`baseline_years >= 2 & disruption_years == 2 & post_years >= 2` sobre años con completitud >=95%). La auditoría 0017 §7 verificó que, con esta extracción, la lectura literal del freeze y la implementación R producen la misma lista de 30. No se cambió la muestra; la precisión queda documentada en la auditoría.

## Control contra specification searching

La lista se genera por código a partir de reglas predefinidas; no se selecciona manualmente. `design-freeze.md` §9 prohíbe cambiar muestra/ventana/métrica por conveniencia de resultados.
