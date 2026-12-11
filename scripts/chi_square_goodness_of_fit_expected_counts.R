observed <- matrix (c(9, 22, 20, 7))
#expected value =  

expected <- c(15.5,15.5,13.5,13.5)

chisq_test <- chisq.test(x = observed, p = expected / sum(expected), simulate.p.value=FALSE)


print(chisq_test)

