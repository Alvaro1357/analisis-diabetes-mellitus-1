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


