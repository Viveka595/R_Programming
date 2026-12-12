# Monthly sales data
month <- c("Jan", "Feb", "Mar", "Apr", "May", "Jun","Jul", "Aug", "Sep", "Oct", "Nov", 
           "Dec")
sales <- c(120, 135, 128, 150, 165, 172,160, 180, 195, 188, 210, 225)
# 1. Bar chart
barplot(sales, names.arg = month, col = "skyblue", main = "Monthly Sales",
        xlab = "Month", ylab = "Sales", las = 2)
# 2. Line graph
plot(sales, type = "o",    xaxt = "n",    col = "blue",
     lwd = 2,   pch = 16,    main = "Monthly Sales Trend",   xlab = "Month",     ylab = 
       "Sales")
axis(1, at = 1:12, labels = month)
# 3. Pie chart
pie(sales,
    labels = month,
    col = rainbow(12),
    main = "Monthly Sales Distribution")
# 4. Histogram
hist(sales,
     breaks = 6,
     col = "lightgreen",
     main = "Distribution of Monthly Sales",
     xlab = "Sales",
     ylab = "Frequency")
# Summary statistics
print(summary(sales))
print(mean(sales))