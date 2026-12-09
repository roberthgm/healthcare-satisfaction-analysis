library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)
library(psych)
library(corrplot)
library(GGally)
library(skimr)
library(naniar)
datos <- read_excel("polo.xlsx")

#exploracion
dim(datos)
names(datos)
head(datos)
tail(datos)
str(datos)
glimpse(datos)
summary(datos)
skim(datos)

# 4. CALIDAD DE DATOS
colSums(is.na(datos))
sum(is.na(datos))
sum(duplicated(datos))

# 5. TIPOS Y ESTRUCTURA
sapply(datos, class)
sapply(datos, function(x) length(unique(x)))

# 6. ESTADÍSTICA DESCRIPTIVA
describe(datos)

estadisticas <- datos %>%
  summarise(across(
    everything(),
    list(
      media = ~mean(.x, na.rm = TRUE),
      mediana = ~median(.x, na.rm = TRUE),
      moda = ~as.numeric(names(which.max(table(.x)))),
      desviacion = ~sd(.x, na.rm = TRUE),
      varianza = ~var(.x, na.rm = TRUE),
      minimo = ~min(.x, na.rm = TRUE),
      maximo = ~max(.x, na.rm = TRUE),
      Q1 = ~quantile(.x, 0.25, na.rm = TRUE),
      Q3 = ~quantile(.x, 0.75, na.rm = TRUE)
    )
  ))

estadisticas

# 7. FRECUENCIAS
frecuencias <- datos %>%
  pivot_longer(everything(),
               names_to = "variable",
               values_to = "valor") %>%
  count(variable, valor) %>%
  group_by(variable) %>%
  mutate(porcentaje = 100 * n / sum(n))

frecuencias

# 8. DISTRIBUCIONES
datos_largos <- datos %>%
  pivot_longer(everything(),
               names_to = "variable",
               values_to = "valor")

ggplot(datos_largos, aes(x = valor)) +
  geom_histogram(binwidth = 1, fill = "steelblue",
                 color = "white") +
  facet_wrap(~variable, scales = "free_y") +
  labs(title = "Distribución de respuestas",
       x = "Puntuación", y = "Frecuencia") +
  theme_minimal()


# 10. DIAGRAMAS DE CAJA
ggplot(datos_largos, aes(x = variable, y = valor)) +
  geom_boxplot(fill = "lightblue") +
  labs(title = "Diagramas de caja por ítem",
       x = "Ítems", y = "Puntuación") +
  theme_minimal()

# 11. VALORES ATÍPICOS
atipicos <- datos_largos %>%
  group_by(variable) %>%
  mutate(
    Q1 = quantile(valor, 0.25, na.rm = TRUE),
    Q3 = quantile(valor, 0.75, na.rm = TRUE),
    IQR = IQR(valor, na.rm = TRUE),
    limite_inferior = Q1 - 1.5 * IQR,
    limite_superior = Q3 + 1.5 * IQR
  ) %>%
  filter(valor < limite_inferior | valor > limite_superior)

atipicos
count(atipicos, variable)

# 12. MATRIZ DE CORRELACIÓN
correlaciones <- cor(datos, use = "complete.obs",
                     method = "pearson")

round(correlaciones, 3)

corrplot(correlaciones,
         method = "color",
         type = "upper",
         addCoef.col = "black",
         tl.col = "black",
         tl.srt = 45,
         number.cex = 0.6)

# 13. DISPERSIÓN ENTRE VARIABLES
ggpairs(datos)

# 14. CONSISTENCIA INTERNA
alpha(datos)

# 15. PUNTUACIÓN TOTAL
datos <- datos %>%
  mutate(puntuacion_total = rowSums(across(everything()),
                                    na.rm = FALSE))

summary(datos$puntuacion_total)

ggplot(datos, aes(x = puntuacion_total)) +
  geom_histogram(binwidth = 5, fill = "darkseagreen",
                 color = "white") +
  labs(title = "Distribución de puntuación total",
       x = "Puntuación total", y = "Frecuencia") +
  theme_minimal()

# 16. EXPORTAR RESULTADOS
write.csv(estadisticas, "estadisticas_descriptivas.csv",
          row.names = FALSE)

write.csv(correlaciones, "matriz_correlaciones.csv")

write.csv(atipicos, "valores_atipicos.csv",
          row.names = FALSE)
