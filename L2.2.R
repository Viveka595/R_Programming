# 1. Create data
data <- data.frame(
  Mathematics = c(65, 72, 58, 80, 75, 68, 90, 62),
  Statistics  = c(70, 75, 60, 85, 78, 72, 88, 65),
  Economics   = c(62, 68, 55, 78, 72, 65, 85, 60)
)
cat('#Data Matrix =\n')
marks<-data.matrix(data)
print(marks)
# 2. Covariance matrix
cov_matrix <- cov(marks)
print(cov_matrix)
# 3. Correlation matrix
cor_matrix <- cor(marks)
print(round(cor_matrix, 4))
# 4. Eigenvalues of correlation matrix
eigen_result <- eigen(cor_matrix)
print(eigen_result$values)
# Percentage of variation explained by first eigenvalue
percentage <- eigen_result$values[1] / sum(eigen_result$values) * 100
print(percentage)
# 5. Find highest correlation pair
cor_check <- cor_matrix
cor_check[lower.tri(cor_check, diag = TRUE)] <- NA
max_cor <- max(cor_check, na.rm = TRUE)
max_pair <- which(cor_check == max_cor, arr.ind = TRUE)
cat("Highest correlation:", max_cor, "\n")
cat("Subject pair:",
    rownames(cor_check)[max_pair[1]],
    "and",
    colnames(cor_check)[max_pair[2]], "\n")