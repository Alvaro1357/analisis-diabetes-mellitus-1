# =====================================================================
# 01_analisis_descriptivo.R
# Analisis descriptivo de la base s08_diabetes_mellitus.csv
# Ejecutar desde la raiz del proyecto (abrir analisis_diabetes.Rproj).
# Salidas: resultados/tablas/*.csv  y  graficos/*.png
# =====================================================================
if (!requireNamespace("tidyverse", quietly = TRUE)) install.packages("tidyverse")
library(tidyverse)

dir.create("resultados/tablas", recursive = TRUE, showWarnings = FALSE)
dir.create("graficos", recursive = TRUE, showWarnings = FALSE)

# ---- 1. Importar y preparar -----------------------------------------
datos <- read_csv("datos/s08_diabetes_mellitus.csv", show_col_types = FALSE)

niveles <- c("Control_optimo", "Control_aceptable",
             "Control_deficiente", "Control_muy_deficiente")
datos <- datos |>
  mutate(Nivel_control_glucemico = factor(Nivel_control_glucemico, levels = niveles))

vars_num <- c("Edad", "HbA1c", "Anios_diabetes")

# ---- 2. Estructura y calidad de datos -------------------------------
resumen_general <- tibble(
  Indicador = c("Registros", "Variables", "Datos faltantes", "Filas duplicadas"),
  Valor     = c(nrow(datos), ncol(datos), sum(is.na(datos)), sum(duplicated(datos)))
)
write_csv(resumen_general, "resultados/tablas/resumen_general.csv")

faltantes <- tibble(variable = names(datos), datos_faltantes = colSums(is.na(datos)))
write_csv(faltantes, "resultados/tablas/datos_faltantes.csv")

# ---- 3. Estadisticos descriptivos -----------------------------------
estadisticos <- map_dfr(vars_num, function(v) {
  x <- datos[[v]]
  tibble(variable = v, count = length(x), mean = mean(x), std = sd(x),
         min = min(x), `25%` = unname(quantile(x, .25)), `50%` = median(x),
         `75%` = unname(quantile(x, .75)), max = max(x))
}) |> mutate(across(where(is.numeric), ~ round(.x, 3)))
write_csv(estadisticos, "resultados/tablas/estadisticos_descriptivos.csv")

# ---- 4. Frecuencias --------------------------------------------------
write_csv(datos |> count(across(all_of("Sexo")), name = "frecuencia") |> arrange(desc(frecuencia)),
          "resultados/tablas/frecuencias_sexo.csv")
write_csv(datos |> count(across(all_of("Tratamiento")), name = "frecuencia") |> arrange(desc(frecuencia)),
          "resultados/tablas/frecuencias_tratamiento.csv")
write_csv(datos |> count(across(all_of("Nivel_control_glucemico")), name = "frecuencia"),
          "resultados/tablas/frecuencias_nivel_control_glucemico.csv")

# ---- 5. HbA1c segun nivel de control y segun tratamiento -------------
write_csv(
  datos |> group_by(Nivel_control_glucemico) |>
    summarise(n = n(), media = round(mean(HbA1c), 2), mediana = round(median(HbA1c), 2),
              minimo = min(HbA1c), maximo = max(HbA1c), .groups = "drop"),
  "resultados/tablas/hba1c_por_nivel_control.csv")

write_csv(
  datos |> group_by(Tratamiento) |>
    summarise(n = n(), hba1c_media = round(mean(HbA1c), 2), edad_media = round(mean(Edad), 2),
              anios_diabetes_media = round(mean(Anios_diabetes), 2), .groups = "drop"),
  "resultados/tablas/resumen_por_tratamiento.csv")

write_csv(
  datos |> group_by(Tratamiento) |>
    summarise(n = n(), media = round(mean(HbA1c), 2), mediana = round(median(HbA1c), 2),
              de = round(sd(HbA1c), 2), .groups = "drop"),
  "resultados/tablas/hba1c_por_tratamiento.csv")

# ---- 6. Correlaciones exploratorias ----------------------------------
corr <- round(cor(datos[vars_num]), 3)
write_csv(as_tibble(corr, rownames = "variable"), "resultados/tablas/correlaciones_pearson.csv")

# ---- 7. Graficos ------------------------------------------------------
tema <- theme_minimal(base_size = 12)
giro <- theme(axis.text.x = element_text(angle = 25, hjust = 1))

p1 <- ggplot(datos, aes(x = Nivel_control_glucemico)) + geom_bar(fill = "#2E75B6") +
  labs(title = "Frecuencia por nivel de control glucemico", x = "Nivel", y = "Frecuencia") + tema + giro
ggsave("graficos/frecuencia_nivel_control.png", p1, width = 8, height = 5, dpi = 130)

p2 <- ggplot(datos, aes(x = HbA1c)) + geom_histogram(bins = 15, fill = "#2E75B6", color = "white") +
  labs(title = "Distribucion de HbA1c", x = "HbA1c", y = "Frecuencia") + tema
ggsave("graficos/distribucion_hba1c.png", p2, width = 7, height = 5, dpi = 130)

p3 <- ggplot(datos, aes(x = Nivel_control_glucemico, y = HbA1c)) + geom_boxplot(fill = "#9DC3E6") +
  labs(title = "HbA1c por nivel de control", x = "Nivel", y = "HbA1c") + tema + giro
ggsave("graficos/hba1c_por_nivel_control.png", p3, width = 8, height = 5, dpi = 130)

p4 <- ggplot(datos, aes(x = Anios_diabetes, y = HbA1c, color = Tratamiento)) + geom_point(alpha = .7) +
  labs(title = "HbA1c y anios con diabetes por tratamiento", x = "Anios con diabetes",
       y = "HbA1c", color = "Tratamiento") + tema
ggsave("graficos/hba1c_anios_tratamiento.png", p4, width = 8, height = 5, dpi = 130)

p5 <- ggplot(datos, aes(x = Tratamiento, y = HbA1c)) + geom_boxplot(fill = "#9DC3E6") +
  labs(title = "HbA1c por tratamiento", x = "Tratamiento", y = "HbA1c") + tema
ggsave("graficos/hba1c_por_tratamiento.png", p5, width = 8, height = 5, dpi = 130)

message("Listo: tablas en resultados/tablas y graficos en graficos/.")
