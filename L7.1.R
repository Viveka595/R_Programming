# 1-4. Parameters
n <- 20
x <- 4

# 1. Likelihood function
cat('#Likelihood function-\n')
likelihood <- function(p) {
  dbinom(x, size = n, prob = p)
}
print(likelihood(0.2))

# 2. Beta prior
alpha <- 2
beta <- 8

# 3.Derive the posterior distribution
cat('#Driven Posterior Distribution-\n')
prior_mean <- alpha / (alpha + beta)
print(prior_mean)

# 4. Calculation Posterior Distribution (x=4\)
cat('#Calculation of Posterior Distribution (x=4)-\n')
alpha_post <- alpha + x
beta_post <- beta + n - x

print(alpha_post)
print(beta_post)

# 5. Posterior mean calculation
cat('#Calculate the posterior mean-\n')
posterior_mean <- alpha_post / (alpha_post + beta_post)
print(posterior_mean)

# 6.Calculate the Posterior Variance
cat('#Calculate the Posterior Variance-\n')
posterior_variance <-alpha_post * beta_post /((alpha_post + beta_post)^2 *(alpha_post + beta_post + 1))

print(posterior_variance)

# 7. Obtain a 95% credible interval
cat('#95% credible interval-\n')
credible_interval <- qbeta(
  c(0.025, 0.975),
  shape1 = alpha_post,
  shape2 = beta_post
)

print(credible_interval)
# 8. Plot the prior and posterior distributions
p <- seq(0, 1, length.out = 1000)

plot(
  p, dbeta(p, 2, 8),
  type = "l", lwd = 2,
  col = "blue",
  xlab = "Defective probability (p)",
  ylab = "Density",
  main = "Prior and Posterior Distributions"
)

lines(p, dbeta(p, 6, 24),
      col = "red", lwd = 2)

legend(
  "topright",
  legend = c("Prior: Beta(2,8)",
             "Posterior: Beta(6,24)"),
  col = c("blue", "red"),
  lwd = 2
)

# 10. Comparison
cat('#camparision-\n')
prior_mean <- alpha / (alpha + beta)
sample_prop <- x / n

cat("\nComparison:\n")
cat(sprintf("Prior Mean:        %.4f\n", prior_mean))
cat(sprintf("Sample Proportion: %.4f\n", sample_prop))
cat(sprintf("Posterior Mean:    %.4f\n", post_mean))
