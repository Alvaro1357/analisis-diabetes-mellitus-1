# Sistematización de Métodos Estadísticos: análisis de diabetes mellitus

## Descripción del proyecto
Repositorio destinado a la documentación del proceso de análisis de datos mediante métodos estadísticos, utilizando documentos reproducibles. Se trabaja con la base `s08_diabetes_mellitus.csv` (200 registros y 6 variables: edad, sexo, HbA1c, años con diabetes, tratamiento y nivel de control glucémico).

## Objetivo general
Sistematizar los procedimientos de análisis estadístico para facilitar la interpretación, organización y reproducción de los resultados.

## Objetivos específicos
- Organizar y preparar bases de datos.
- Aplicar métodos estadísticos descriptivos e inferenciales.
- Elaborar tablas y gráficos estadísticos.
- Interpretar los resultados obtenidos.
- Documentar los procedimientos de análisis.

## Metodología
1. Recolección de datos.
2. Limpieza y preparación de datos.
3. Análisis estadístico descriptivo.
4. Análisis estadístico inferencial.
5. Visualización de resultados.
6. Interpretación y conclusiones.

## Estructura del repositorio
| Carpeta / archivo | Contenido |
|---|---|
| `datos/` | Base de datos en CSV. |
| `scripts/` | Código en R (descriptivo e inferencial). |
| `resultados/` | Tablas (`tablas/`) e informe breve. |
| `graficos/` | Visualizaciones estadísticas (PNG). |
| `documentacion/` | Planteamiento, diccionario de variables, metodología, conclusiones, referencias y el documento reproducible (`analisis_reproducible.Rmd`). |

## Ejecución
1. Abrir `analisis_diabetes.Rproj` en RStudio.
2. Ejecutar `scripts/01_analisis_descriptivo.R` y luego `scripts/02_analisis_inferencial.R`.
3. Opcional: abrir `documentacion/analisis_reproducible.Rmd` y presionar **Knit** para generar el informe HTML completo.
4. Consultar los resultados en `resultados/` y `graficos/`.

Los scripts instalan `tidyverse` si no está disponible.

## Hallazgos principales
- 200 registros, 6 variables, sin datos faltantes y 1 fila duplicada.
- HbA1c media 8.46; tratamiento más frecuente: Metformina (71).
- La HbA1c difiere entre tratamientos (Kruskal-Wallis, p < 0.001): Metformina es menor que Combinado e Insulina. Es una diferencia descriptiva y probablemente refleja la gravedad de cada grupo, no eficacia.
- No hay diferencia de HbA1c por sexo (p = 0.37).
- El nivel de control se asocia con el tratamiento (p < 0.001), no con el sexo.
- Edad y años con diabetes se correlacionan (r = 0.51); la HbA1c no se correlaciona con ellas.

## Limitaciones y privacidad
No se conoce la fuente, el diseño de muestreo ni si los registros son reales o simulados (confirmar con el docente). El análisis es exploratorio y no demuestra causalidad ni eficacia terapéutica. El nivel de control glucémico parece derivado de la HbA1c, por lo que no se prueba esa asociación. Aunque no hay identificadores directos, no publicar datos de salud reales sin autorización.

## Estado del proyecto
En desarrollo.
