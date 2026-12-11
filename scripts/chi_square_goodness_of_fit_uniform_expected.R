
observed <- c(9, 22, 20, 7)

# Calculate expected values 
total_observed <- sum(observed)
expected <- rep(total_observed / length(observed), length(observed))

# Convert observed values to a matrix for compatibility with chisq.test
observed_matrix <- matrix(observed, nrow = 1)

# Chi-squared test
chisq_test <- chisq.test(x = observed_matrix, p = expected / sum(expected), simulate.p.value = FALSE)

print("Observed values:")
print(observed)
print("Expected values:")
print(expected)
print("Chi-squared test result:")
print(chisq_test)
