# Interpretación de resultados — Satisfacción en atención médica

**Base de datos:** `polo.xlsx` · **Muestra:** 12 810 respuestas · **Escala:** Likert 1–10 · **Ítems:** 10 (a–j)
**Fecha de ejecución:** 02/10/2026 · **R 4.6.1**

---

## 1. Archivos generados

| Archivo | Contenido |
|---|---|
| `resultados_consola.txt` | Salida completa de la consola al ejecutar `polo.r` (249 líneas) |
| `graficos/01_distribucion_respuestas.png` | Histogramas facetados por ítem |
| `graficos/02_diagramas_caja.png` | Diagramas de caja por ítem |
| `graficos/03_distribucion_puntuacion_total.png` | Histograma de la puntuación total |
| `graficos/04_matriz_correlaciones.png` | Matriz de correlación (Pearson) con coeficientes |
| `graficos/05_matriz_dispersion.png` | Matriz de dispersión `ggpairs` (muestra aleatoria de 4 000 filas) |
| `resultados_graficos_consola.txt` | Salida de consola de la exportación gráfica |
| `estadisticas_descriptivas.csv` | Estadísticos por ítem (media, mediana, moda, DE, var, mín, máx, Q1, Q3) |
| `matriz_correlaciones.csv` | Matriz de correlaciones |
| `valores_atipicos.csv` | Registros marcados como atípicos por el criterio 1.5 × IQR |

`polo.r` se ejecutó **sin modificar**. Para poder guardar los gráficos (el script original solo los dibuja) se creó el script complementario `polo_graficos.R`, que reproduce los mismos gráficos y los exporta con `ggsave()`.

---

## 2. Calidad de los datos

- **n = 12 810 respuestas**, 10 variables, todas numéricas, 10 valores únicos por ítem (1 a 10).
- **Valores faltantes: 0.** No hubo que aplicar imputación ni eliminación de casos.
- **Filas duplicadas: 1 229 (9.59 %).** En una escala de 1 a 10 con 10 ítems hay 10 mil millones de combinaciones posibles, por lo que estas repeticiones son **patrones de respuesta coincidentes, no necesariamente registros duplicados por error**. Aun así, conviene verificar si corresponden a respuestas reales distintas o a copias en la captura.
- **Valores atípicos: 1 528 registros** (criterio de Tukey, 1.5 × IQR), concentrados en el ítem `c` (432), `d` (269), `b` (192) y `f` (185).
  **Advertencia:** con una escala acotada de 1 a 10 y un rango intercuartílico de 2 puntos, el umbral inferior cae en 3. Todos los "atípicos" son **calificaciones bajas (1–3), nunca altas**, porque el límite superior siempre supera el 10 posible. Es decir, el criterio no está detectando errores de captura, sino **las peores experiencias**, que es justamente lo que interesa estudiar. No conviene eliminarlos.
- Distribución simétrica en todos los ítems (sesgo entre −0.44 y −0.77), sin valores extremos que distorsionen.

---

## 3. Estadísticos descriptivos por ítem

| Ítem | Descripción | Media | DE | Mediana | Mín | Máx | Q1 | Q3 |
|:---:|---|---:|---:|---:|---:|---:|---:|---:|
| a | Tiempo desde la petición de cita hasta la consulta | **6.30** | 2.08 | 6 | 1 | 10 | 5 | 8 |
| b | Información brindada sobre el estado de salud | 7.13 | 1.71 | 7 | 1 | 10 | 6 | 8 |
| c | Cumplimiento del horario de atención médica | 6.69 | 1.94 | 7 | 1 | 10 | 6 | 8 |
| d | Atención del personal administrativo | 6.75 | 1.75 | 7 | 1 | 10 | 6 | 8 |
| e | Trato del personal asistencial no médico | 7.02 | 1.64 | 7 | 1 | 10 | 6 | 8 |
| f | Trato del personal médico | **7.79** | 1.58 | 8 | 1 | 10 | 7 | 9 |
| g | Duración de la consulta | 7.18 | 1.71 | 7 | 1 | 10 | 6 | 8 |
| h | Tiempo de espera para la atención | **6.42** | 1.99 | 7 | 1 | 10 | 6 | 8 |
| I | Trámites administrativos | **6.37** | 1.87 | 6 | 1 | 10 | 5 | 8 |
| j | Claridad de la explicación del tratamiento y pautas | **7.42** | 1.69 | 8 | 1 | 10 | 6 | 9 |

**Lectura rápida**

- **Lo mejor valorado: el trato humano.** El personal médico (`f`, 7.79) y la claridad con que se explica el tratamiento (`j`, 7.42) concentran las medias más altas y las medianas más altas (8). Además son los ítems con menor dispersión junto con `e`: la experiencia de trato es alta y además bastante homogénea entre los usuarios.
- **Lo peor valorado: los tiempos y el papeleo.** La espera hasta la consulta (`a`, 6.30), los trámites administrativos (`I`, 6.37) y la espera en el día de la atención (`h`, 6.42) están en el extremo inferior, y son precisamente los ítems con **medianas de 6 o menos**.
- **El ítem `a` es el más inestable**: DE = 2.08 y rango intercuartílico 5–8 (más amplio que cualquier otro). Hay usuarios que lo valoran con 10 y otros con 1: la espera de la cita no se vive igual para todos. Esta heterogeneidad es el hallazgo más interesante para segmentar después.
- Ningún ítem baja de media 6.3 y ninguno sube de 7.8: **no hay fallos catastróficos generalizados**. El problema es de intensidad, no de presencia.

---

## 4. Puntuación total

| Mínimo | Q1 | Mediana | Media | Q3 | Máximo |
|---:|---:|---:|---:|---:|---:|
| 15 | 60 | 69 | **69.09** (DE = 13.54) | 78 | 100 |

- El promedio general es **69 de 100**, con la mediana justo por debajo (69), lo que indica una distribución prácticamente simétrica.
- El 50 % central se sitúa entre 60 y 78 puntos.
- Solo el **0.79 %** de los usuarios alcanza la puntuación máxima (100) y el **0.69 %** obtiene 30 puntos o menos.
- **No hay valores extremos** en la puntuación total; ver la advertencia de la sección 6.

---

## 5. Consistencia interna y correlaciones

### Alpha de Cronbach

**α = 0.912** para los 10 ítems → consistencia interna **excelente**. La escala es fiable para comparar grupos y medir cambios en el tiempo.

Al eliminar cada ítem, el alpha baja a un rango de 0.68–0.79:

| Ítem eliminado | a | b | c | d | e | f | g | h | I | j |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| α resultante | 0.69 | 0.78 | 0.79 | 0.77 | 0.74 | 0.75 | 0.77 | 0.76 | 0.72 | 0.77 |

Ningún ítem debe eliminarse: **todos aportan** a la medición del constructo. El ítem `a` es el que más aporta (su eliminación hace caer más el alpha), y `c` el que menos.

### Correlaciones (Pearson)

Todas las correlaciones son **positivas y moderadas** (rango 0.376 – 0.691). Ninguna supera 0.70, lo que indica que **no hay redundancia entre ítems** (buena propiedad) pero también que el cuestionario está midiendo varios facetas y no un solo constructo puro.

**Correlaciones más altas (pares que se mueven juntos):**

| Par | r | Lectura |
|---|---:|---|
| f – j | **0.69** | Buen trato médico y claridad de explicaciones |
| d – e | **0.69** | Atención administrativa y trato asistencial no médico |
| b – j | 0.68 | Información del estado de salud y claridad del tratamiento |
| c – h | 0.67 | Cumplimiento del horario y tiempo de espera |
| f – g | 0.66 | Trato médico y duración de la consulta |
| g – j | 0.66 | Duración y calidad de la explicación |

**Correlaciones más bajas:**

| Par | r | Lectura |
|---|---:|---|
| a – f | **0.38** | La espera de la cita y el trato médico son casi independientes |
| f – I | 0.39 | Trato médico y trámites, también poco relacionados |
| a – j | 0.40 | Espera de cita y claridad de explicaciones |

**Estructura que emerge del mapa de correlaciones:**

1. **Un bloque "trato e información"** muy cohesionado: `b`, `d`, `e`, `f`, `j` se correlacionan entre 0.48 y 0.69. Es el núcleo de la satisfacción y la parte mejor consolidada del servicio.
2. **Un bloque "logística del tiempo"**: `c` y `h` correlacionan 0.67, y `g` se conecta con ellos de forma moderada. El cumplimiento del horario y la espera del día son la misma cara de un mismo problema.
3. **El ítem `a` queda aislado**: es el que menos se correlaciona con el resto (0.38 – 0.52). El tiempo de espera hasta la cita es una experiencia **estructuralmente distinta**, no derivada de cómo se atiende al paciente. Esto tiene una implicación práctica: mejorar el trato **no va a corregir** la espera de la cita; son dos problemas con dos soluciones diferentes.

---

## 6. Advertencias para la interpretación (importante)

Cinco ítems no tienen la misma polaridad que el resto, lo que **contamina la puntuación total y el alpha**:

| Ítem | Problema |
|---|---|
| `a` Tiempo desde la petición de cita | Puntuación **alta = peor servicio** (polaridad invertida) |
| `h` Tiempo de espera para la atención | Puntuación **alta = peor servicio** (polaridad invertida) |
| `g` Duración de la consulta | **Ambigua**: una consulta más larga no es ni mejor ni peor en sí misma |
| `I` Trámites administrativos | **Ambigua**: no queda claro si se pide rapidez o si un 10 significa "trámites impecables" o "mucho papeleo". Es fácil de resolver reescribiendo el enunciado, p. ej. *"Rapidez y facilidad de los trámites administrativos"* |
| `c` Cumplimiento del horario | Correcta, pero fácilmente se confundirá con `h` si no se explican |

**Recomendación:** antes de publicar el resultado global, (1) invertir `a` y `h` (`11 − valor`) y (2) reformular `g` e `I` en la versión definitiva del cuestionario. Sin esos cambios, un paciente que espera mucho pero recibe buen trato suma puntos altos y termina con una puntuación media, y uno con trato parcial pero espera inmediata queda igual: la puntuación total no es un índice puro de satisfacción. Con el criterio actual solo es válida la comparación **entre ítems**, no la puntuación global.

---

## 7. Conclusiones

1. **La calidad del trato humano es el activo del servicio.** El personal médico (7.79) y la explicación del tratamiento (7.42) son los ítems mejor valorados, con la menor dispersión: es una percepción muy alta y consistente. Prácticamente no hay margen de mejora ahí.
2. **Las cifras de tiempos y trámites son las oportunidades de mejora.** Espera de la cita (6.30), trámites (6.37) y espera en el día (6.42) concentran el peor desempeño, y son los dos únicos ítems con mediana ≤ 6. Correlacionan entre sí (c–h = 0.67), de modo que atacar la agenda y los trámites atacaría el mismo frente.
3. **La espera hasta la cita (`a`) es el problema más severo y más heterogéneo.** La media más baja (6.30), la DE más alta (2.08) y el menor vínculo con el resto del constructo. Sugiere un problema de gestión de agenda/capacidad, no de trato. Conviene segmentar este ítem por unidad, servicio o mes para localizar dónde se concentra.
4. **La escala es fiable** (α = 0.912) y no presenta redundancia: sirve para comparar grupos y para medir la evolución tras intervenciones. Con las correcciones de polaridad del punto 6, admitiría además un índice único de satisfacción y análisis factorial confirmatorio.

---

## 8. Cómo reproducir

```bash
cd satisfaccion-atencion-medica
Rscript polo.r        > resultados_consola.txt        2>&1   # análisis + CSVs
Rscript polo_graficos.R > resultados_graficos_consola.txt 2>&1   # PNG en graficos/
```

> El `.~lock.polo.xlsx#` indica que el Excel estaba abierto en LibreOffice durante la ejecución; no afecta la lectura, pero conviene cerrarlo para evitar que se sobrescriba con versiones desactualizadas.