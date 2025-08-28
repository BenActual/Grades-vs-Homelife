# 📘 Grades vs Home Life — Predicting Student Performance

This project explores how **household factors** (family size, parental education, travel time, etc.) influence student final grades.  
Using **R (tidyverse, caret, randomForest)**, we performed exploratory data analysis (EDA), preprocessing, and predictive modeling (kNN & Random Forest) to answer:

> **How do household factors affect a student’s academic performance?**

---

## 🔎 Methods
- **EDA**: scatterplots, boxplots, and histograms to explore family and study factors.  
- **Preprocessing**: factor encoding, scaling numeric values, dummy variables.  
- **Modeling**:  
  - kNN regression (10-fold CV, k=11)  
  - Random Forest regression (10-fold CV, ntree=500)  
- **Evaluation**: Root Mean Squared Error (RMSE), feature importance.  

---

## 📊 Key Visuals

### Study Time vs Final Grade
<img width="1582" height="772" alt="Study Time vs  Final Grade" src="https://github.com/user-attachments/assets/2d956ba8-2694-458e-a72a-a154ac29445d" />


### Travel Time vs Final Grade
<img width="1582" height="772" alt="Travel Time vs  Final Grade" src="https://github.com/user-attachments/assets/38a09200-f7e6-480c-824b-3c3737f42c69" />


### Travel Time vs Absences
<img width="1582" height="772" alt="Travel Time vs  Absences" src="https://github.com/user-attachments/assets/3e1dc108-5e2b-4288-a483-495b11a6c267" />


### Parental Education + Status vs Final Grade
<img width="1582" height="772" alt="Parental Status, Education Level, and Final Grade" src="https://github.com/user-attachments/assets/344dfe13-8116-47e8-a568-5a00e9b7a9e8" />


---

## 📈 Model Performance

- **kNN average RMSE:** ~4.6  
- **Random Forest average RMSE:** ~4.5 (slightly better)  

Random Forest consistently outperformed kNN across cross-validation folds.

---

## 🌟 Feature Importance (Random Forest)

Top predictors of student grades:  
- **Absences** (most important)  
- **Study Time**  
- **Free Time**  
- Parental Education (moderate effect)  
- Family Size and Travel Time (minimal impact)  

---

## ✅ Takeaways
- Student effort (attendance, study time, free time) had the **strongest impact** on grades.  
- Household structure (family size, travel time) showed **weak correlation**.  
- Parental education had a **moderate positive effect**.  
- Behavior factors outweigh static household factors in predicting academic success.  

---

## 🚀 How to Run
Clone repo and install dependencies:  
```r
install.packages(c("tidyverse","caret","randomForest","rpart","rpart.plot"))
