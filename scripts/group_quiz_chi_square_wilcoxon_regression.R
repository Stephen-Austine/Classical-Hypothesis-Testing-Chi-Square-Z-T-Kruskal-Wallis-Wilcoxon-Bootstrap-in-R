# 01
data <- matrix(c(31, 469, 185, 1315), nrow = 2, byrow = TRUE,
               dimnames = list(c("Vaccinated", "Non-Vaccinated"),
                               c("Affected", "Not Affected")))
chi_square_test <- chisq.test(data)
print(chi_square_test)

#Output:
#Interpretation: Since the p-value  0.0001815 < 0.05, reject h0
#There is strong evidence that vaccination reduces the likelihood of a smallpox attack.
#Final Verdict: Vaccination is effective in preventing smallpox attacks.

# 02
brand_A <- c(2.1, 4.0, 6.3, 5.4, 4.8, 3.7, 6.1, 3.3)
brand_B <- c(4.1, 0.6, 3.1, 2.5, 4.0, 6.2, 1.6, 2.2, 1.9, 5.4)
wilcox_test <- wilcox.test(brand_A, brand_B, alternative = "two.sided")
print(wilcox_test)

#Interpretation: Since the p-value 0.1422>0.05, fail to reject h0
#There is no significant difference in the median nicotine content between the two brands.
#Final Verdict: The median nicotine content of Brand A and Brand B is statistically similar.

# 03
verbal_scores <- c(112, 113, 110, 113, 112, 114, 109, 113)
english_scores <- c(69, 65, 75, 70, 70, 75, 68, 72)
# Fit Linear Regression
model <- lm(english_scores ~ verbal_scores)
summary(model)
# Plot with Regression Line
plot(verbal_scores, english_scores, main = "Regression: Verbal vs. English Scores",
     xlab = "Verbal Reasoning Score", ylab = "English Test Score")
abline(model, col = "green")

#Interpretation:Since the p-value 0.8616>0.05, fail to reject h0
#The verbal reasoning score does not significantly predict English test scores.
#Final Verdict: There is no significant linear relationship between verbal reasoning and English test scores.

