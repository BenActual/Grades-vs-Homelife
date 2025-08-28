# Grades vs Home Life — Predicting Student Performance (R)

Analyze how household factors relate to student final grades using EDA and ML (kNN, Random Forest).  
Built in R with tidyverse + caret; includes preprocessing, cross-validation, and feature importance.

## Key Questions
How do family size, parental education, and travel time impact a student’s academic performance?

## Dataset
Public student performance dataset (Google Sheets CSV mirror).  
Loaded directly in the script:
`https://docs.google.com/spreadsheets/d/1DPaEZ2G75lnUXOYjRjPNdZSBvr9O6SbEoYXlRgyKTow/gviz/tq?tqx=out:csv`

## Methods
- EDA: scatter/box plots of study time, travel time, family size, parental education
- Preprocessing: factor encoding, dummy variables, scaling, 80/20 split
- Modeling: 10-fold CV for **kNN (k=11)** and **Random Forest (ntree=500)**
- Evaluation: RMSE per fold; feature importance for RF

## Results (Summary)
- RF avg RMSE ≈ **4.5** (better than kNN ≈ **4.6**)
- **Absences** strongest predictor; **study time** and **free time** also influential
- Parental education = moderate effect; family size & travel time = small effect

## Repo Structure
