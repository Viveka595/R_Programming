# Data
x <- c(12, 15, 14, 16, 13, 17, 15, 14, 16)
n <- length(x)
sigma2 <- 4

# 1. Sample mean
cat('#Sample mean-\n')
x_bar <- mean(x)
print(x_bar)

# 2. Prior parameters
mu_0 <- 10
tau2_0 <- 9

# 3, 4, 5. Posterior distribution, mean, and variance
cat('#Posterior distribution, mean, and variance-\n')
tau2_n <- 1 / ( (1 / tau2_0) + (n / sigma2) )
mu_n <- tau2_n * ( (mu_0 / tau2_0) + (n * x_bar / sigma2) )
print(tau2_n)
print(mu_n)

# 6. 95% Credible Interval
cat('#95% Credible Interval-\n')
z_crit <- qnorm(0.975)
cred_int <- c(mu_n - z_crit * sqrt(tau2_n), mu_n + z_crit * sqrt(tau2_n))

cat(sprintf("Sample Mean (x_bar): %.4f\n", x_bar))
cat(sprintf("Posterior Mean:      %.4f\n", mu_n))
cat(sprintf("Posterior Variance:  %.4f (SD: %.4f)\n", tau2_n, sqrt(tau2_n)))
cat(sprintf("95%% Credible Interval: [%.4f, %.4f]\n", cred_int[1], cred_int[2]))

# 7. Plot Prior, Normalized Likelihood, and Posterior
mu_vals <- seq(6, 20, length.out = 1000)

prior_dens <- dnorm(mu_vals, mean = mu_0, sd = sqrt(tau2_0))
post_dens  <- dnorm(mu_vals, mean = mu_n, sd = sqrt(tau2_n))
lik_dens   <- dnorm(mu_vals, mean = x_bar, sd = sqrt(sigma2 / n))

plot(mu_vals, post_dens, type = "l", col = "blue", lwd = 2,
     xlab = expression(mu), ylab = "Density",
     main = expression(paste("Prior, Likelihood, and Posterior Distributions of ", mu)),
     ylim = c(0, max(c(prior_dens, post_dens, lik_dens))))
lines(mu_vals, prior_dens, col = "red", lwd = 2, lty = 2)
lines(mu_vals, lik_dens, col = "darkgreen", lwd = 2, lty = 3)
legend("topleft", legend = c("Prior: N(10, 9)", 
                             "Likelihood: N(x_bar, 4/9)", 
                             "Posterior: N(14.61, 0.42)"),
       col = c("red", "darkgreen", "blue"), lty = c(2, 3, 1), lwd = 2)

# 8. Compare Classical vs. Bayesian estimates
cat('#Compare-\n')
classical_ci <- c(x_bar - z_crit * sqrt(sigma2 / n), x_bar + z_crit * sqrt(sigma2 / n))
cat("\nComparison of Estimates:\n")
cat(sprintf("Classical MLE:       %.4f | 95%% CI: [%.4f, %.4f]\n", x_bar, classical_ci[1], classical_ci[2]))
cat(sprintf("Bayesian Post. Mean: %.4f | 95%% CI: [%.4f, %.4f]\n", mu_n, cred_int[1], cred_int[2]))
