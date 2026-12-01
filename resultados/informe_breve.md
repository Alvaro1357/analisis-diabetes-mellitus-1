# Informe breve de resultados

Base `s08_diabetes_mellitus.csv`: 200 registros y 6 variables, sin datos faltantes y con 1 fila duplicada.

## Descripción
- Edad media: 60.2 años (rango 35–82).
- HbA1c media: 8.46 (rango 5.9–13.0); confirmar unidad.
- Años con diabetes: media 12.9 (rango 1–29).
- Sexo: Masculino 107, Femenino 93.
- Tratamiento: Metformina 71, Combinado 61, Insulina 52, Otros_orales 16.
- Nivel de control: Control_aceptable 62, Control_deficiente 56, Control_muy_deficiente 44, Control_optimo 38.

La categoría más frecuente es Control_aceptable. Los rangos de HbA1c de cada categoría no se solapan, por lo que el nivel de control parece derivarse de la HbA1c; su diferencia de HbA1c es esperable por construcción y no se somete a prueba.

## Inferencia
| Pregunta | Prueba | Resultado |
|---|---|---|
| HbA1c según tratamiento | Kruskal-Wallis | H = 34.71, gl = 3, p < 0.001, ε² = 0.17 |
| Pareadas (Holm) | Wilcoxon | Metformina < Combinado (p = 0.002) y < Insulina (p < 0.001); Otros_orales < Insulina (p = 0.029); resto no significativo |
| HbA1c según sexo | t de Welch | t = −0.90, p = 0.371 (sin diferencia) |
| Nivel de control según tratamiento | Chi-cuadrado | χ² = 43.30, gl = 9, p < 0.001, V = 0.27 |
| Nivel de control según sexo | Chi-cuadrado | χ² = 1.70, gl = 3, p = 0.638 |
| Edad y años con diabetes | Pearson | r = 0.51, IC 95 % 0.40–0.60, p < 0.001 |
| HbA1c con edad / años con diabetes | Pearson | r = −0.08 (p = 0.257) / r = 0.03 (p = 0.689) |

La HbA1c se aparta de la normalidad en la mayoría de los grupos, por lo que se priorizó la prueba no paramétrica. Las diferencias entre tratamientos son descriptivas y no prueban eficacia (los grupos pueden diferir en gravedad).

Tablas completas en `resultados/tablas/`. Se requiere conocer la procedencia, el diseño de muestreo, las unidades y el diccionario de datos para ampliar la interpretación.
