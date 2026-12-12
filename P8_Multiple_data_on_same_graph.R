x <- 1:5

y1 <- c(2, 4, 6, 8, 10)
y2 <- c(1, 3, 5, 7, 9)

plot(x, y1,
     type = "l",
     main = "Multiple Line Graph",
     xlab = "X",
     ylab = "Y")

lines(x, y2)