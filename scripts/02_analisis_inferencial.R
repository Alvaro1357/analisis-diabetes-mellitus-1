# =====================================================================
# 02_analisis_inferencial.R
# Pruebas de hipotesis sobre s08_diabetes_mellitus.csv
# Ejecutar desde la raiz del proyecto (abrir analisis_diabetes.Rproj).
# Salidas: resultados/tablas/*.csv
# Nota: las comparaciones de HbA1c entre categorias de control NO se
# prueban, porque esas categorias parecen derivarse de la HbA1c (circular).
# =====================================================================
if (!requireNamespace("tidyverse", quietly = TRUE)) install.packages("tidyverse")
library(tidyverse)

dir.create("resultados/tablas", recursive = TRUE, showWarnings = FALSE)
set.seed(2026)
s4 <- function(x) signif(x, 4)
guardar <- function(df, nombre) write_csv(df, file.path("resultados/tablas", nombre), na = "")

niveles <- c("Control_optimo", "Control_aceptable",
             "Control_deficiente", "Control_muy_deficiente")
datos <- read_csv("datos/s08_diabetes_mellitus.csv", show_col_types = FALSE) |>
  mutate(Sexo = factor(Sexo), Tratamiento = factor(Tratamiento),
         Nivel_control_glucemico = factor(Nivel_control_glucemico, levels = niveles))
n <- nrow(datos)

# ---- 1. Normalidad de HbA1c (Shapiro-Wilk) ---------------------------
sw_g <- shapiro.test(datos$HbA1c)
normalidad <- bind_rows(
  tibble(grupo = "Global", n = n, W = s4(unname(sw_g$statistic)), p_valor = s4(sw_g$p.value)),
  map_dfr(levels(datos$Tratamiento), function(t) {
    x  <- datos$HbA1c[datos$Tratamiento == t]
    sw <- shapiro.test(x)
    tibble(grupo = t, n = length(x), W = s4(unname(sw$statistic)), p_valor = s4(sw$p.value))
  })
)
guardar(normalidad, "normalidad_shapiro_hba1c.csv")

# ---- 2. HbA1c segun tratamiento (Kruskal-Wallis + ANOVA) -------------
kw  <- kruskal.test(HbA1c ~ Tratamiento, data = datos)
av  <- summary(aov(HbA1c ~ Tratamiento, data = datos))[[1]]
eps2 <- unname(kw$statistic) / (n - 1)
eta2 <- av$`Sum Sq`[1] / sum(av$`Sum Sq`)
guardar(tibble(
  prueba = c("Kruskal-Wallis", "ANOVA de un factor"),
  estadistico = round(c(unname(kw$statistic), av$`F value`[1]), 3),
  gl = c("3", "3; 196"),
  p_valor = s4(c(kw$p.value, av$`Pr(>F)`[1])),
  tamano_efecto = round(c(eps2, eta2), 3),
  medida_efecto = c("epsilon cuadrado", "eta cuadrado")),
  "comparacion_hba1c_por_tratamiento.csv")

# Comparaciones pareadas (Wilcoxon, ajuste de Holm)
ph <- pairwise.wilcox.test(datos$HbA1c, datos$Tratamiento,
                           p.adjust.method = "holm", exact = FALSE)
ph_tab <- as.data.frame(as.table(ph$p.value)) |>
  filter(!is.na(Freq)) |>
  transmute(grupo_1 = as.character(Var1), grupo_2 = as.character(Var2),
            p_ajustada_holm = s4(Freq))
guardar(ph_tab, "comparaciones_pareadas_tratamiento.csv")

# ---- 3. HbA1c segun sexo ----------------------------------------------
tt <- t.test(HbA1c ~ Sexo, data = datos)               # Welch (Femenino - Masculino)
wt <- wilcox.test(HbA1c ~ Sexo, data = datos, exact = FALSE)
guardar(tibble(
  prueba = c("t de Welch", "Wilcoxon-Mann-Whitney"),
  estadistico = c(round(unname(tt$statistic), 3), unname(wt$statistic)),
  gl = c(round(unname(tt$parameter), 1), NA),
  p_valor = s4(c(tt$p.value, wt$p.value)),
  diferencia_medias_F_menos_M = c(round(unname(tt$estimate[1] - tt$estimate[2]), 3), NA),
  ic95_inf = c(round(tt$conf.int[1], 3), NA),
  ic95_sup = c(round(tt$conf.int[2], 3), NA)),
  "comparacion_hba1c_por_sexo.csv")

# ---- 4. Asociaciones con el nivel de control (chi-cuadrado) ----------
chi_fila <- function(etiqueta, var) {
  tab <- table(datos[[var]], datos$Nivel_control_glucemico)
  ch  <- chisq.test(tab)
  v   <- sqrt(unname(ch$statistic) / (sum(tab) * min(dim(tab) - 1)))
  mc  <- if (min(ch$expected) < 5)
    chisq.test(tab, simulate.p.value = TRUE, B = 10000)$p.value else NA
  tibble(asociacion = etiqueta, chi2 = round(unname(ch$statistic), 3),
         gl = unname(ch$parameter), p_valor = s4(ch$p.value),
         p_montecarlo = s4(mc), v_cramer = round(v, 3),
         celdas_esperados_menor_5 = sum(ch$expected < 5))
}
guardar(bind_rows(chi_fila("Sexo vs Nivel de control", "Sexo"),
                  chi_fila("Tratamiento vs Nivel de control", "Tratamiento")),
        "pruebas_chi_cuadrado.csv")

# ---- 5. Correlaciones con pruebas -------------------------------------
pares <- list(c("Edad", "HbA1c"), c("Anios_diabetes", "HbA1c"), c("Edad", "Anios_diabetes"))
correlaciones <- map_dfr(pares, function(p) {
  x  <- datos[[p[1]]]; y <- datos[[p[2]]]
  pe <- cor.test(x, y, method = "pearson")
  sp <- cor.test(x, y, method = "spearman", exact = FALSE)
  bind_rows(
    tibble(variable_1 = p[1], variable_2 = p[2], metodo = "Pearson",
           coeficiente = round(unname(pe$estimate), 3),
           ic95_inf = round(pe$conf.int[1], 3), ic95_sup = round(pe$conf.int[2], 3),
           p_valor = s4(pe$p.value)),
    tibble(variable_1 = p[1], variable_2 = p[2], metodo = "Spearman",
           coeficiente = round(unname(sp$estimate), 3),
           ic95_inf = NA_real_, ic95_sup = NA_real_, p_valor = s4(sp$p.value)))
})
guardar(correlaciones, "correlaciones_pruebas.csv")

message("Listo: tablas inferenciales en resultados/tablas.")
