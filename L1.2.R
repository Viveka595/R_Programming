# 1. Create grouped frequency data
income <- data.frame(
  Class = c("10-20", "20-30", "30-40","40-50", "50-60", "60-70"),
  Lower = c(10, 20, 30, 40, 50, 60),
  Upper = c(20, 30, 40, 50, 60, 70),
  Frequency = c(5, 8, 12, 15, 7, 3)
)
# Class midpoints
income$Midpoint <- (income$Lower + income$Upper) / 2
# Cumulative frequency
income$Cumulative_Frequency <- cumsum(income$Frequency)
# Total frequency
N <- sum(income$Frequency)
# 2. Approximate mean
mean_income <- sum( income$Frequency * income$Midpoint) / N
# Approximate population variance
variance_income <- sum( income$Frequency * (income$Midpoint - mean_income)^2) / N
# Standard deviation
sd_income <- sqrt(variance_income)
# 3. Median class and grouped median
median_position <- N / 2
median_class <- which( income$Cumulative_Frequency >= median_position)[1]
L <- income$Lower[median_class]
CF <- if (median_class == 1) 0 else
  income$Cumulative_Frequency[median_class - 1]
fm <- income$Frequency[median_class]
h <- income$Upper[median_class] -  income$Lower[median_class]
median_income <- L +  ((median_position - CF) / fm) * h
# 4. Coefficient of variation
cv <- (sd_income / mean_income) * 100
# Display results
print(income)
cat("Total frequency:", N, "\n")
cat("Approximate mean:", mean_income, "\n")
cat("Approximate variance:", variance_income, "\n")
cat("Standard deviation:", sd_income, "\n")
cat("Median class:", income$Class[median_class], "\n")
cat("Approximate median:", median_income, "\n")
cat("Coefficient of variation:", cv, "%\n")
# 5. Percentage in the modal class
modal_class <- which.max(income$Frequency)
modal_percentage <- income$Frequency[modal_class] / N * 100
cat("Modal class:", income$Class[modal_class], "\n")
cat("Percentage in modal class:", modal_percentage, "%\n")