install.packages("reshape2")

data <- data.frame(
  A = c(68, 72, 77, 42, 53),
  B = c(72, 53, 63, 53, 48),
  C = c(60, 82, 64, 75, 72),
  D = c(48, 61, 57, 64, 50),
  E = c(64, 65, 70, 68, 53)
)

# Convert the data to a long format for the Kruskal-Wallis test
library(reshape2)
long_data <- melt(data, variable.name = "Group", value.name = "Value")

# Perform Kruskal-Wallis test
kruskal_result <- kruskal.test(Value ~ Group, data = long_data)

# Display test results
cat("Kruskal-Wallis Test Results:\n")
print(kruskal_result)
# Interpretation at alpha = 0.05 and 0.01
alpha_05 <- 0.05
alpha_01 <- 0.01

cat("\nInterpretation at alpha = 0.05:\n")
cat(c(
  "The test is not significant at alpha = 0.05. No significant differences among groups.\n",
  "The test is significant at alpha = 0.05. At least one group is different.\n"
)[(kruskal_result$p.value < alpha_05) + 1])

cat("\nInterpretation at alpha = 0.01:\n")
cat(c(
  "The test is not significant at alpha = 0.01. No significant differences among groups.\n",
  "The test is significant at alpha = 0.01. At least one group is different.\n"
)[(kruskal_result$p.value < alpha_01) + 1])