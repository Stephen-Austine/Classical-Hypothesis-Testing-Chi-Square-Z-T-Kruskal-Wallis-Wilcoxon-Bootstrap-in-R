# Q2 (1)
data <- matrix(c(60, 40, 54, 44, 
                 46, 53, 41, 57), 
               nrow = 4, byrow =TRUE)

# Add row and column names (optional for clarity)
rownames(data) <- c("B1", "B2", "B3", "B4")
colnames(data) <- c("A1", "A2")

# Display the contingency table
print("Contingency Table:")
print(data)

# Perform the Chi-square test of independence
test_result <- chisq.test(data)


# Display the test result
print("Chi-square Test Result:")
print(test_result)


