# Lung Cancer Survival Analysis in R

## Objective
Survival analysis of the NCCTG Lung Cancer dataset (`lung` from R's `survival` package, n = 228, events = 165) to evaluate survival differences by sex, age, and ECOG performance status.

## Key Methods
- **Data Cleaning:** Recoded event status (`0 = censored`, `1 = dead`) and handled missing values for `ph.ecog`.
- **Kaplan-Meier Estimation:** Plotted overall and sex-stratified survival curves.
- **Log-Rank Test:** Tested statistical significance of survival differences between males and females.
- **Multivariable Cox Proportional Hazards Model:** Evaluated the adjusted effect of sex, age, and `ph.ecog`.
- **Model Diagnostics:** Assessed the Proportional Hazards (PH) assumption using Schoenfeld residuals (`cox.zph()`).

## Key Results
- **Log-Rank Test (Sex):** Significant survival difference between males and females (Chisq = 10.3, p = 0.001).
- **Cox PH Model 1 (`sex + age`):**
  - Female HR = 0.60 (95% CI: 0.43–0.83, p = 0.002)
  - Age HR = 1.02 (95% CI: 1.00–1.04, p = 0.065)
  - Concordance = 0.603
  - Global PH Test p = 0.25 (assumption satisfied)
- **Cox PH Model 2 (`sex + age + ph.ecog`):**
  - Female HR = 0.58 (95% CI: 0.42–0.81)
  - `ecog_f1` HR = 1.51 (p = 0.040), `ecog_f2` HR = 2.47 (p < 0.001), `ecog_f3` HR = 7.06 (p = 0.058)
  - Concordance = 0.637 (improved from 0.603)
  - Global PH Test p = 0.17 (assumption satisfied)

## Kaplan-Meier Survival Curve
![KM Plot](km_plot.png)

## How to Run
1. Install/load the `survival` package in R.
2. Run `survival_analysis.R` to reproduce the curves, statistical tests, and Cox PH models.
