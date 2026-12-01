# Diccionario de variables

Base: `datos/s08_diabetes_mellitus.csv` (200 filas, 6 columnas, sin datos faltantes).
Las unidades y definiciones marcadas con (*) no vienen documentadas y deben confirmarse con el docente.

| Variable | Tipo | Valores / rango observado | Descripción |
|---|---|---|---|
| `Edad` | Numérica discreta | 35 a 82 | Edad del paciente, en años (*). |
| `Sexo` | Categórica nominal | Masculino (107), Femenino (93) | Sexo registrado. |
| `HbA1c` | Numérica continua | 5.9 a 13.0 | Hemoglobina glicosilada, probablemente en % (*). |
| `Anios_diabetes` | Numérica discreta | 1 a 29 | Años transcurridos desde el diagnóstico de diabetes (*). |
| `Tratamiento` | Categórica nominal | Metformina (71), Combinado (61), Insulina (52), Otros_orales (16) | Tratamiento registrado. |
| `Nivel_control_glucemico` | Categórica ordinal | Control_optimo (38), Control_aceptable (62), Control_deficiente (56), Control_muy_deficiente (44) | Categoría de control glucémico. |

## Observación sobre `Nivel_control_glucemico`
Los rangos observados de HbA1c por categoría no se solapan:

| Categoría | HbA1c mínima | HbA1c máxima |
|---|---|---|
| Control_optimo | 5.9 | 6.9 |
| Control_aceptable | 7.0 | 7.9 |
| Control_deficiente | 8.0 | 9.4 |
| Control_muy_deficiente | 9.6 | 13.0 |

Esto sugiere que la categoría se derivó de la HbA1c con cortes cercanos a 7, 8 y 9.5. Es una inferencia a partir de los datos, no una definición documentada (*).
