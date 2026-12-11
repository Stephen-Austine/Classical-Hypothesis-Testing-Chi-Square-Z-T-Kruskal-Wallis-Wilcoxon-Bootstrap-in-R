# Define the frequencies and probabilities for the variables
frequencies <- c(224, 119, 130, 48, 59)
names(frequencies) <- c("A1", "A2", "A3", "A4", "A5")

probabilities <- c(0.4, 0.2, 0.2, 0.1, 0.1)
names(probabilities) <- c("A1", "A2", "A3", "A4", "A5")

# Calculate total observations and expected frequencies
total <- sum(frequencies)
expected_frequencies <- probabilities * total

# Perform Chi-Square Goodness-of-Fit Test
chisq_test <- chisq.test(frequencies, p = probabilities)

# Display observed and expected frequencies
cat("Observed Frequencies:\n")
print(frequencies)

cat("\nExpected Frequencies:\n")
print(expected_frequencies)

# Display test results
cat("\nChi-Square Test Results:\n")
print(chisq_test)

#Hypotheses:
  cat("\nHypotheses:\n")
  cat("1. Null Hypothesis (H0): The observed frequencies follow the specified probability distribution.\n")
  cat("2. Alternative Hypothesis (H1): The observed frequencies do not follow the specified probability distribution.\n")

  cat("\nAdditional Hypotheses to Explore:\n")
  cat("3. The observed frequency for A1 is disproportionately higher than expected.\n")
  cat("4. Variables A4 and A5 may contribute to significant deviations.\n")
  cat("5. The probability distribution is not uniform across all variables.\n")
  cat("6. Grouping variables into two categories (e.g., high and low frequency) impacts the goodness-of-fit.\n")