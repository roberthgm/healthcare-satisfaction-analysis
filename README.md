# Satisfacción de usuarios en atención médica

Análisis exploratorio en R de una encuesta de satisfacción (**12 810 respuestas**, 10 ítems en escala Likert 1–10).

## Hallazgos
- **Lo mejor valorado es el trato humano**: trato del personal médico (media 7.79) y claridad al explicar el tratamiento (7.42).
- **Lo peor valorado son los tiempos y el papeleo**: espera hasta la cita (6.30), trámites (6.37) y espera el día de la atención (6.42).
- Los "atípicos" por IQR son siempre calificaciones bajas: reflejan las peores experiencias, no errores de captura, así que no se eliminan.
- Interpretación completa en [`interpretacion.md`](interpretacion.md) e informe en [`informe.pdf`](informe.pdf).

## Contenido
| Archivo | Descripción |
|---|---|
| `polo.r` | Análisis principal (descriptivos, calidad de datos, correlaciones, atípicos) |
| `polo_graficos.R` | Exporta los gráficos a `graficos/` |
| `polo.xlsx` | Datos |
| `*.csv`, `resultados_*.txt` | Resultados exportados |
| `informe.tex` / `informe.pdf` | Informe en LaTeX |

**Stack:** R · tidyverse · psych · corrplot · GGally · LaTeX
