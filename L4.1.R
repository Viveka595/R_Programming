# Function definitions
f <- function(x) x^2
g <- function(x) x^3 - 2*x^2 + x + 1
# 1. Plot using plot()
x <- seq(-5, 5, length.out = 1000)
plot(x, f(x),
     type = "l",
     col = "blue",
     lwd = 2,
     ylim = c(-100, 150),
     main = "Graphs of f(x) and g(x)",
     xlab = "x",
     ylab = "Function value")
lines(x, g(x), col = "red", lwd = 2, lty = 2)
abline(h = 0, col = "black", lty = 3)
legend("topleft",
       legend = c("f(x) = x^2",
                  "g(x) = x^3 - 2x^2 + x + 1"),
       col = c("blue", "red"),
       lty = c(1, 2),
       lwd = 2)
# 2. Plot using curve()
curve(x^2,
      from = -5, to = 5,
      col = "blue", lwd = 2,
      ylim = c(-100, 150),
      main = "Function Plots Using curve()",
      xlab = "x", ylab = "y")
curve(x^3 - 2*x^2 + x + 1,
      from = -5, to = 5,
      add = TRUE, col = "red",
      lwd = 2, lty = 2)
abline(h = 0, lty = 3)
legend("topleft",
       legend = c("f(x) = x^2", "g(x)"),
       col = c("blue", "red"),
       lty = c(1, 2),
       lwd = 2)
# 3. Numerical roots
print(polyroot(c(0, 0, 1)))       # Roots of x^2
print(polyroot(c(1, 1, -2, 1)))  # Roots of g(x)