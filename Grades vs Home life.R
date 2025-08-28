library(rpart)
library(rpart.plot)
library(tidyverse)
library(caret)
library(randomForest)

##### Contributions

# Ben Shelton is responsible for all work done. 


##### Summary

# In this we study how family size, school location, and travel time influence student grades at home. We predict that students in urban areas and 
# those with shorter travel times perform better, and larger families can be a challenge. With EDA and regression models, we will determine these relationships and see how home environments affect academic achievement.
#####

##### Question were trying to answer with this data.

# QUESTION: How do household factors, such as family size, parental education, and travel time, impact a student’s academic performance?

#####

##### Data
# Student final grade based on family factors - regression
grades <- read_csv("https://docs.google.com/spreadsheets/d/1DPaEZ2G75lnUXOYjRjPNdZSBvr9O6SbEoYXlRgyKTow/gviz/tq?tqx=out:csv")
#####


##### EDA processing

summary(grades)
glimpse(grades)
str(grades)


# study time vs. final grade
ggplot(grades, aes(x = studytime, y = final_grade)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", color = "blue") +
  labs(title = "Study Time vs. Final Grade", x = "Study Time (Hours)", y = "Final Grade") +
  theme_minimal()
# Observations:not a lot of difference between people who study for 1-2 hours, however if you study over 2.5 hours you're more likely to have a higher grade. 

# family size vs. final grade
ggplot(grades, aes(x = famsize, y = final_grade)) +
  geom_point() +
  geom_smooth(method = "lm", se = TRUE, color = "blue") +
  labs(title = "Family Size vs. Final Grade", x = "Family Size", y = "Final Grade")
# Observations: can't pull any observations from this 

# parental education vs. final grade
ggplot(grades, aes(x = (m_edu + f_edu) / 2, y = final_grade)) +
  geom_point() +
  geom_smooth(method = "lm", se = TRUE, color = "blue") +
  labs(title = "Parental Education vs. Final Grade", x = "Parental Education (Average)", y = "Final Grade")
# Observations: If your parents hare educated you are more likely to get a higher grade

#  travel time vs. final grade
ggplot(grades, aes(x = traveltime, y = final_grade)) +
  geom_point() +
  geom_smooth(method = "lm", se = TRUE, color = "blue") +
  labs(title = "Travel Time vs. Final Grade", x = "Travel Time", y = "Final Grade")
# Observations: Longer travel times have negative effects on your final grade

#  free time vs. final grade
ggplot(grades, aes(x = freetime, y = final_grade)) +
  geom_point() +
  geom_smooth(method = "lm", se = TRUE, color = "blue") +                              
  labs(title = "Free Time vs. Final Grade", x = "Free Time", y = "Final Grade")
# Observations: Nothing to strong here, it does seem you  will have an eaiser time getting a better grade with more free time, however the effect is pretty weak.

# Travel time vs. absences
ggplot(grades, aes(x = traveltime, y = absences)) +
  geom_jitter(alpha = 0.5) +
  geom_smooth(method = "lm", color = "blue") +
  labs(title = "Travel Time vs. Absences",
       x = "Travel Time (1 = Short, 4 = Long)",
       y = "Number of Absences") +
  theme_minimal()
# Observations: low correlation not a very powerful predictor 

# Boxplot: Parental Education vs. Final Grade
ggplot(grades, aes(x = as.factor((m_edu + f_edu) / 2), y = final_grade)) + # NOTE: were averaging the parents *joint* edu scores so for example:  mom is 1 and dad is 0 their parent edu score would be 0.5 
  geom_boxplot(fill = "lightblue", outlier.color = "red") +
  labs(title = "Parental Education vs. Final Grade", x = "Parental Education (Average)", y = "Final Grade") +
  theme_minimal()
# Observations: For the most part it is better for the students final score if their parents have a higher edu score, however there is an outlier of o.5 performing above average 

# Histogram of sample size of parent education
ggplot(grades, aes(x = (m_edu + f_edu) / 2)) +
  geom_histogram(binwidth = 0.5, fill = "skyblue", color = "black") +
  labs(title = "Sample Size Distribution by Parental Education Level",
       x = "Parental Education Level (Average)",
       y = "Number of Students") +
  theme_minimal()
# Observation: So the outlier of 0.5 in the last graph can be explained by the small sample size of the 0.5 parental score. 

# Boxplot: Study Time vs. Final Grade
ggplot(grades, aes(x = as.factor(studytime), y = final_grade)) +
  geom_boxplot(fill = "lightgreen", outlier.color = "red") +
  labs(title = "Study Time vs. Final Grade", x = "Study Time (Hours)", y = "Final Grade") +
  theme_minimal()
# Observations: Shows the same as the scatter plot, however if one was to pick the best 3 has the highest and better averages than any other study time peramiters. 

# Boxplot: Travel Time vs. Final Grade
ggplot(grades, aes(x = as.factor(traveltime), y = final_grade)) +
  geom_boxplot(fill = "lightcoral", outlier.color = "red") +
  labs(title = "Travel Time vs. Final Grade", x = "Travel Time", y = "Final Grade") +
  theme_minimal()
# Observations: same observation: Longer travel times have negative effects on your final grade

# Boxplot: Romance vs. Final Grade
ggplot(grades, aes(x = as.factor(romantic), y = final_grade)) +
  geom_boxplot(fill = "lightcoral", outlier.color = "red") +
  labs(title = "Romance vs. Final Grade", x = "Romance", y = "Final Grade") +
  theme_minimal()
# Observations: Not a high impact but non romantic does slightly better

# Boxplot: Activities vs. Final Grade
ggplot(grades, aes(x = as.factor(activities), y = final_grade)) +
  geom_boxplot(fill = "lightcoral", outlier.color = "red") +
  labs(title = "Activities vs. Final Grade", x = "Activities", y = "Final Grade") +
  theme_minimal()
# Observations: Having activities outside of school does help but once again not big impact

# Boxplot: Parental Status vs. Final Grade
ggplot(grades, aes(x = p_status, y = final_grade, fill = p_status)) +
  geom_boxplot(alpha = 0.7) +
  labs(title = "Parental Status vs. Final Grade", x = "Parental Status", y = "Final Grade") +
  theme_minimal() +
  scale_fill_manual(values = c("#F8766D", "#00BFC4"))
# Observations: Parents that are toetgher have more variance
 
# Boxplot: Parental Status + Parent edu score vs Final grade
ggplot(grades, aes(x = as.factor((m_edu + f_edu) / 2), y = final_grade, fill = p_status)) +
  geom_boxplot(alpha = 0.7) +
  labs(title = "Parental Status, Education Level, and Final Grade",
       x = "Parental Education Level (Average)",
       y = "Final Grade",
       fill = "Parental Status") +
  theme_minimal()
# Observations: Parents with higher edu scores and are together seem to better for the students final score 

# Boxplot : Family size vs. Final grade
ggplot(grades_cleaned, aes(x = famsize, y = final_grade, fill = famsize)) +
  geom_boxplot(alpha = 0.7) +
  labs(title = "Family Size vs. Final Grade",
       x = "Family Size",
       y = "Final Grade") +
  theme_minimal()
# Observations: doesn't seem to have a large differences between the two groups. Less than 3 is a tiny bit more consistent 


#####

##### Preprocessing/cleaning

# Steps : Selecting the relevant colums, Changes charcters to a factor to fit the model, scaling numerical data, splitting data into train / test sets. 

# Drop irrelevant columns
grades_cleaned = grades %>%
  select(final_grade, p_status, famsize, m_edu, f_edu, traveltime, 
         internet, studytime, freetime, activities, absences)

head(grades_cleaned)

#facotring all chr colums
grades_cleaned$p_status = as.factor(grades_cleaned$p_status)
grades_cleaned$famsize = as.factor(grades_cleaned$famsize)
grades_cleaned$internet = as.factor(grades_cleaned$internet)
grades_cleaned$activities = as.factor(grades_cleaned$activities)

# Scale numerical columns using tidyverse
grades_cleaned = grades_cleaned %>%
  mutate(
    m_edu = as.numeric(scale(m_edu, center = TRUE, scale = TRUE)),
    f_edu = as.numeric(scale(f_edu, center = TRUE, scale = TRUE)),
    traveltime = as.numeric(scale(traveltime, center = TRUE, scale = TRUE)),
    studytime = as.numeric(scale(studytime, center = TRUE, scale = TRUE)),
    freetime = as.numeric(scale(freetime, center = TRUE, scale = TRUE)),
    absences = as.numeric(scale(absences, center = TRUE, scale = TRUE))
  )

glimpse(grades_cleaned)
head(grades_cleaned)

# Convert categorical variables to dummy variables (if needed)
dummy_vars = dummyVars(final_grade ~ ., data = grades_cleaned, fullRank = TRUE)
grades_ts = predict(dummy_vars, newdata = grades_cleaned) %>% data.frame()

# Add final_grade back
grades_ts$final_grade = grades_cleaned$final_grade

# Split the data into 80 training and 20 testing
set.seed(321)
train_index = createDataPartition(grades_ts$final_grade, p = 0.8, list = FALSE)
grades_train = grades_ts[train_index, ]
grades_test = grades_ts[-train_index, ]

# Create 10 folds for cross-validation
folds = createFolds(grades_train$final_grade, k = 10)
folds


#####

##### Modeling

#---------------------------------------kNN model----------------------------------------------#

# Initialize a dataframe to store errors
results_df = data.frame(fold_number = integer(), rmse = numeric())

# Loop through each fold
for (i in 1:length(folds)) {
  
  # Split into training and testing sets based on folds
  train_index = folds[[i]]
  train_data = grades_train[train_index, ]
  test_data = grades_train[-train_index, ]
  
  # Train kNN model
  knn_model = knnreg(final_grade ~ ., data = train_data, k = 11)  
  
  # Predict on test data
  predictions = predict(knn_model, newdata = test_data)
  
  # Calculate RMSE
  rmse = sqrt(mean((predictions - test_data$final_grade)^2))
  
  # Store results
  results_df[i, "fold_number"] = i
  results_df[i, "rmse"] = rmse
}

results_df

# Plot RMSE across folds
ggplot(results_df, aes(x = fold_number, y = rmse)) +
  geom_line(color = "blue") +
  geom_point(color = "blue") +
  labs(title = "Test RMSE Across Folds", x = "Fold Number", y = "RMSE") +
  theme_minimal()

#---------------------------------------kNN model----------------------------------------------#

#---------------------------------------Random Forest model------------------------------------#


# Create an empty dataframe to store RMSE values
results_df = data.frame(fold_number = integer(), rmse = numeric())

# Loop through each fold for cross-validation
for (i in 1:length(folds)) {
  
  # Split data into training and testing based on folds
  train_index = folds[[i]]
  train_data = grades_train[train_index, ]
  test_data = grades_train[-train_index, ]
  
  # Train the Random Forest model
  rf_model = randomForest(final_grade ~ ., data = train_data, ntree = 500)
  
  # Make predictions
  predictions = predict(rf_model, test_data)
  
  # Calculate RMSE
  rmse = sqrt(mean((predictions - test_data$final_grade)^2))
  
  # Store results
  results_df[i, "fold_number"] = i
  results_df[i, "rmse"] = rmse
}

# Print results
print(results_df)


ggplot(results_df, aes(x = fold_number, y = rmse)) +
  geom_line(color = "blue") +
  geom_point(color = "blue") +
  labs(title = "Test RMSE Across Folds", x = "Fold Number", y = "RMSE") +
  theme_minimal()

# Evaluate feature importance
importance(rf_model)


#---------------------------------------Random Forest model------------------------------------#

#####

##### Conclusion

# ===========================================
# Model Performance Analysis
# ===========================================

# kNN Model:
# - The best k-value found was 11, providing the most stable RMSE across folds.
# - The average RMSE across cross-validation was ~4.6.

# Random Forest Model:
# - The average RMSE across cross-validation was ~4.5, slightly better than kNN.
# - Feature importance analysis revealed:
#   - Absences had the strongest impact on student performance.
#   - Free time and study time were also influential.
#   - Parental education was moderately important.
#   - Family size and travel time had less impact than expected.

# ===========================================
# Did This Work Well?
# ===========================================

# - Yes, the models provided insights into which household factors influence student grades.
# - Random Forest outperformed kNN.
# - The models showed that student effort (study time, attendance) is more influential than static household factors.

# ===========================================
# Next Steps for Improvement
# ===========================================

# - The best way to improve the model is to tune the model to colums that are more in the students control to see if we could have a better pediction. 

# ===========================================
# Final Takeaway
# ===========================================

# - The most impactful household factors were attendance, study habits, and free time. I see these an indirect house hold factors however. The student has some level of control over these factors while how educated your parents are out of the students control. 
# - The more direct household factor that was the parents education level. This had a moderately important to the success of the student. 
# - Family size and travel time had minimal effects.
# - Overall these findings suggests that a student’s daily behavior outweighs static household factors in determining academic success.

###
