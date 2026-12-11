b<-rnorm(20,mean=10)
s=sd(b)

s

t.test(b,mu=9)#remember here sigma is not known.
#by default it assumes the CI is 95% and it is a two sided alternative.

