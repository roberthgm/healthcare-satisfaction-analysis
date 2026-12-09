# Patient Satisfaction in Healthcare Services — Survey Analysis

Exploratory analysis in R of a patient satisfaction survey (**12,810 responses**, 10 items on a 1–10 Likert scale).

## Findings
- **Human treatment is rated highest:** treatment by medical staff (mean 7.79) and clarity of treatment explanations (7.42).
- **Waiting times and paperwork are rated lowest:** time until the appointment (6.30), administrative procedures (6.37) and waiting time on the day (6.42).
- IQR "outliers" are always low ratings: they capture the worst experiences, not data-entry errors, so they are kept.
- Data quality: 0 missing values; 9.6% repeated response patterns analyzed rather than blindly removed.

## Contents
| File | Description |
|---|---|
| `polo.r` | Main analysis (descriptives, data quality, correlations, outliers) |
| `polo_graficos.R` | Exports charts to `graficos/` |
| `interpretacion.md` | Full interpretation (Spanish) |
| `informe.tex` / `informe.pdf` | LaTeX report |

## Stack
R · tidyverse · psych · corrplot · GGally · LaTeX

---
*Code comments, notebooks and reports are in Spanish. Spanish documentation: [README.es.md](README.es.md).*
