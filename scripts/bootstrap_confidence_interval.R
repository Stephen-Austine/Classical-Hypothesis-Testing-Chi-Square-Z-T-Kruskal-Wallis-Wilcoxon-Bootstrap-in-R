library(boot)
# 2

data <- c(3, 4, 7, 3, 8, 5, 9, 2, 8, 4)
plot(ecdf(data), main = "Empirical CDF Plot", xlab = "Data Values", ylab = "ECDF")

# 3

# Defining
statistic <- function(data, indices) {
  return(mean(data[indices]))
}

# Perform bootstrap with 1000 replications
bootstrap_results <- boot(data = data, statistic = statistic, R = 1000)
# Computing bootstrap confidence interval
boot.ci(bootstrap_results, type = "perc")
