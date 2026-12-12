# Marks of 15 students
marks <- c(45, 52, 61, 55, 67, 72, 48, 59, 81,76, 64, 70, 58, 85, 63)
# Display data
marks
# Sort data
print(sort(marks))
# Mean
print(mean(marks))
# Median
print(median(marks))
# Mode
if (max(table(marks)) == 1) {
  print("No mode")
} else {
  names(sort(table(marks), decreasing = TRUE))[1]
}
# Minimum and Maximum
print(min(marks))
print(max(marks))
# Range
print(diff(range(marks)))
# Variance
print(var(marks))
# Standard deviation
print(sd(marks))
# Coefficient of variation
cv <- (sd(marks) / mean(marks)) * 100
print(cv)
# Quartiles
print(quantile(marks))
# Interquartile range
print(IQR(marks))
# Skewness
xbar <- mean(marks)
m2 <- mean((marks - xbar)^2)
m3 <- mean((marks - xbar)^3)
m4 <- mean((marks - xbar)^4)
skewness <- m3 / (m2^(3/2))
print(skewness)
# Kurtosis
kurtosis <- m4 / (m2^2)
print(kurtosis)
# Excess kurtosis
excess_kurtosis <- kurtosis - 3
print(excess_kurtosis)

#interpreting distribution
##hist
hist(marks,
     main = "Histogram of Data",
     xlab = "Values",
     ylab = "Frequency",
     col = "skyblue",
     border = "black")

## Density plot
plot(density(marks),
     main = "Density Distribution",
     col = "blue",
     lwd = 2)

## Normal Q-Q plot
qqnorm(marks)
qqline(marks, col = "red")

# Normality test
print(shapiro.test(marks))