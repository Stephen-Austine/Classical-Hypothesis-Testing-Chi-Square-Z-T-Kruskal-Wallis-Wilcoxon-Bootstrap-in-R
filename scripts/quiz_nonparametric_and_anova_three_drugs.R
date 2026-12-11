# Q1
print("When the data does not meet the assumption of normality, e.g., skewed distributions or ordinal data.")
print("When sample sizes are small, making it difficult to verify normality assumptions.")


# Q2
# Data for the three drugs
# Hypotheses
# H0: μ1 = μ2 = μ3 (All three drugs have the same mean response)
# HA: At least one mean response is different.

# Interpretation and Conclusion
# If p-value < 0.05, reject H0. At least one drug has a different mean response.

drug1 <- c(5.90, 5.92, 5.91, 5.89, 5.88)
drug2 <- c(5.51, 5.50, 5.50, 5.49, 5.50)
drug3 <- c(5.01, 5.00, 4.99, 4.98, 5.02)


data <- data.frame(
  value = c(drug1, drug2, drug3),
  drug = factor(rep(c("Drug1", "Drug2", "Drug3"), each = 5))
)
anova_result <- aov(value ~ drug, data = data)
summary(anova_result)



# Q3
# Hypotheses
# H0: μ_diff <= 0 (No improvement in test scores after longer sleep)
# HA: μ_diff > 0 (Test scores improve after longer sleep)

# Interpretation and Conclusion
# If p-value < 0.05, reject H0. There is evidence that longer sleep improves test scores.
first_test <- c(92, 97, 76, 87, 80, 79, 99, 111, 103, 93)
second_test <- c(102, 100, 74, 85, 83, 89, 100, 112, 99, 97)

# Paired t-test
t_test_result <- t.test(second_test, first_test, paired = TRUE, alternative = "greater")
t_test_result



# Q4
# Hypotheses
# H0: Median = 1.8 (The median operation time is 1.8 hours)
# HA: Median != 1.8 (The median operation time is different from 1.8 hours)

# Interpretation and Conclusion
# If p-value < 0.05, reject H0. The median operation time is significantly different from 1.8 hours.
times <- c(1.5, 2.2, 0.9, 1.3, 2.0, 1.6, 1.8, 1.5, 2.0, 1.2, 1.7)
library(BSDA)
sign_test_result <- SIGN.test(times, md = 1.8)
sign_test_result


# QUIZ 5
# Hypotheses
# H0: On-time performance is independent of the airline.
# HA: On-time performance depends on the airline.

# Interpretation and Conclusion
# If p-value < 0.05, reject H0. On-time performance depends on the airline.
data <- matrix(
  c(112, 843, 114, 1416, 61, 896),
  nrow = 3,
  byrow = TRUE
)

rownames(data) <- c("American", "Southwest", "United")
colnames(data) <- c("Delayed", "On-time")

chisq_test_result <- chisq.test(data)
chisq_test_result

