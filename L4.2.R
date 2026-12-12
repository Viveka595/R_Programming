# Define the interval
x <- seq(-2*pi, 2*pi, length.out = 2000)

# 1. Plot sin(x)
curve(sin(x),
      from = -2*pi, to = 2*pi,
      col = "blue", lwd = 2,
      ylim = c(-1, 1),
      main = "Sine Function",
      xlab = "x (radians)", ylab = "sin(x)")

# 2. Plot cos(x)
curve(cos(x),
      from = -2*pi, to = 2*pi,
      col = "red", lwd = 2,
      ylim = c(-1, 1),
      main = "Cosine Function",
      xlab = "x (radians)", ylab = "cos(x)")

# 3. Plot sin(x) and cos(x) together
plot(x, sin(x),
     type = "l", col = "blue", lwd = 2,
     ylim = c(-1, 1),
     main = "Sine and Cosine Functions",
     xlab = "x (radians)", ylab = "Function value")

lines(x, cos(x), col = "red", lwd = 2, lty = 2)

legend("topright",
       legend = c("sin(x)", "cos(x)"),
       col = c("blue", "red"),
       lty = c(1, 2), lwd = 2)

# 4. Plot tan(x), avoiding asymptote connections
tan_x <- tan(x)
tan_x[abs(cos(x)) < 0.03 | abs(tan_x) > 5] <- NA

plot(x, tan_x,
     type = "l", col = "darkgreen", lwd = 2,
     ylim = c(-5, 5),
     main = "Tangent Function",
     xlab = "x (radians)", ylab = "tan(x)")

abline(h = 0, lty = 2)
