hours <- 2:11
marks <- c(45, 50, 55, 62, 65,72, 78, 82, 88, 91)
# 1. Boxplot
boxplot(hours, marks,
        names = c("Study Hours", "Marks"),
        col = c("lightblue", "lightgreen"),
        main = "Boxplot of Study Hours and Marks")
# 2. Scatter plot
plot(hours, marks,
     main = "Study Hours vs Examination Marks",
     xlab = "Study Hours",
     ylab = "Marks",
     pch = 19,
     col = "blue")
# Add regression line
abline(lm(marks ~ hours), col = "red", lwd = 2)
# 3. Covariance

print(cov(hours, marks))
# 4. Pearson correlation coefficient
print(cor(hours, marks, method = "pearson"))