
library(BSDA)
a<-rnorm(20,mean=10, sd=2.5)
a

z.test(a,mu=9,sigma.x=2.5,alternative = "two.sided",conf.level = 0.95) # by default R gives the two sided hypothesis.

# here the alternative hypothesis in the results means that we reject the null hypothesis since the z score is greater than the z alpha over two.

