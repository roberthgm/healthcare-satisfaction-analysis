# Reproduce los graficos de polo.r y los exporta como PNG en ./graficos
# (polo.r no se modifica)

library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)
library(corrplot)
library(GGally)

datos <- read_excel("polo.xlsx")

datos_largos <- datos %>%
  pivot_longer(everything(),
               names_to = "variable",
               values_to = "valor")

dir.create("graficos", showWarnings = FALSE)

etiquetas <- c(
  "a" = "a) Espera de la cita",
  "b" = "b) Info. estado de salud",
  "c" = "c) Horario de atencion",
  "d" = "d) Personal administrativo",
  "e" = "e) Trato no medico",
  "f" = "f) Trato medico",
  "g" = "g) Duracion consulta",
  "h" = "h) Espera de atencion",
  "I" = "I) Tramites administrativos",
  "j" = "j) Claridad del tratamiento"
)

n <- nrow(datos)
cat("Observaciones:", n, "| Variables:", ncol(datos), "\n\n")

# 1. Distribucion de respuestas
p1 <- ggplot(datos_largos, aes(x = valor)) +
  geom_histogram(binwidth = 1, fill = "steelblue", color = "white") +
  facet_wrap(~variable, labeller = as_labeller(etiquetas),
             scales = "free_y") +
  labs(title = "Distribucion de respuestas",
       subtitle = paste0("n = ", format(n, big.mark = ","), " respuestas | escala 1-10"),
       x = "Puntuacion", y = "Frecuencia") +
  theme_minimal() +
  theme(strip.text = element_text(size = 8))

ggsave("graficos/01_distribucion_respuestas.png", p1,
       width = 14, height = 9, dpi = 150)
cat("OK 01_distribucion_respuestas.png\n")

# 2. Diagramas de caja
p2 <- ggplot(datos_largos, aes(x = variable, y = valor)) +
  geom_boxplot(fill = "lightblue", outlier.shape = NA, na.rm = TRUE) +
  labs(title = "Diagramas de caja por item",
       subtitle = paste0("n = ", format(n, big.mark = ","), " respuestas | cajas = Q1-Q3, linea = mediana"),
       x = "Items", y = "Puntuacion") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("graficos/02_diagramas_caja.png", p2,
       width = 12, height = 7, dpi = 150)
cat("OK 02_diagramas_caja.png\n")

# 3. Distribucion de la puntuacion total
datos_total <- datos %>%
  mutate(puntuacion_total = rowSums(across(everything()), na.rm = FALSE))

p3 <- ggplot(datos_total, aes(x = puntuacion_total)) +
  geom_histogram(binwidth = 5, fill = "darkseagreen", color = "white") +
  labs(title = "Distribucion de puntuacion total",
       subtitle = paste0("n = ", format(n, big.mark = ","),
                         " | media = ", round(mean(datos_total$puntuacion_total), 1),
                         " | DE = ", round(sd(datos_total$puntuacion_total), 1),
                         " | rango = 10-100"),
       x = "Puntuacion total (10 items)", y = "Frecuencia") +
  theme_minimal()

ggsave("graficos/03_distribucion_puntuacion_total.png", p3,
       width = 11, height = 7, dpi = 150)
cat("OK 03_distribucion_puntuacion_total.png\n")

# 4. Matriz de correlacion
correlaciones <- cor(datos, use = "complete.obs", method = "pearson")

png("graficos/04_matriz_correlaciones.png", width = 2200, height = 2000, res = 200)
corrplot(correlaciones,
         method = "color",
         type = "upper",
         addCoef.col = "black",
         tl.col = "black",
         tl.srt = 45,
         number.cex = 0.6)
dev.off()
cat("OK 04_matriz_correlaciones.png\n")

# 5. Matriz de dispersion (ggpairs) sobre una muestra para que sea manejable
set.seed(123)
muestra_n <- min(4000, n)
datos_muestra <- datos[sample(seq_len(n), muestra_n), ]

p5 <- ggpairs(datos_muestra,
              columns = names(datos),
              upper = list(continuous = "cor"),
              lower = list(continuous = "points"),
              diag = list(continuous = "density"),
              progress = FALSE)

ggsave("graficos/05_matriz_dispersion.png", p5,
       width = 16, height = 14, dpi = 120)
cat("OK 05_matriz_dispersion.png (muestra aleatoria de", muestra_n, "de", n, "filas)\n")

cat("\nGraficos exportados en:", normalizePath("graficos"), "\n")