# Metodología y limitaciones

## Metodología
Análisis exploratorio descriptivo e inferencial en R, siguiendo los pasos del proyecto:

1. **Recolección de datos:** base `s08_diabetes_mellitus.csv` entregada en el curso.
2. **Limpieza y preparación:** revisión de dimensiones, tipos, datos faltantes (0) y filas duplicadas (1); las categorías de control se ordenaron de óptimo a muy deficiente.
3. **Análisis descriptivo:** frecuencias, media, desviación estándar, cuartiles, mínimo y máximo, y correlación de Pearson.
4. **Análisis inferencial** (nivel de significancia 0.05):
   - Shapiro-Wilk para evaluar la normalidad de la HbA1c.
   - Kruskal-Wallis (principal) y ANOVA (sensibilidad) para HbA1c según tratamiento; comparaciones pareadas de Wilcoxon con ajuste de Holm.
   - t de Welch y Wilcoxon-Mann-Whitney para HbA1c según sexo.
   - Chi-cuadrado (con p-valor de Monte Carlo cuando hay frecuencias esperadas < 5) y V de Cramér para el nivel de control según sexo y tratamiento.
   - Correlaciones de Pearson (con IC 95 %) y Spearman.
5. **Visualización:** barras, histograma, diagramas de caja y dispersión (carpeta `graficos/`).
6. **Interpretación y conclusiones:** ver `conclusiones.md`.

## Limitaciones
- Se desconocen la población, el muestreo, el periodo de observación y si los datos son reales o simulados.
- El nivel de control parece derivado de la HbA1c; por eso no se prueba la diferencia de HbA1c entre niveles (sería circular).
- Los grupos de tratamiento no se asignaron al azar: la diferencia de HbA1c entre ellos puede deberse a la gravedad de la enfermedad (confusión por indicación) y no prueba cuál tratamiento es más eficaz.
- El grupo Otros_orales es pequeño (n = 16).
- Se realizaron varias pruebas sin corrección global de significancia; los resultados son exploratorios.
- No hacer inferencias causales ni recomendaciones clínicas.
