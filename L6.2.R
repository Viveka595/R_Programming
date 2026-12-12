# 1 & 2. Fit the model using glm() with family = poisson
age <- c(22, 25, 28, 30, 35, 38, 42, 45, 48, 52, 55, 60)
claims <- c(1, 1, 2, 2, 3, 4, 4, 5, 6, 7, 8, 10)
data <- data.frame(age, claims)

cat('#PoissonR. summary using glm()-\n')
# Fit Poisson regression model
model <- glm(claims ~ age,family = poisson(link = "log"),data = data)

# Display model summary
print(summary(model))

# 3. Interpret the regression coefficient
cat('#Coffocient interpretation-\n')
print(coef(model))

# Multiplicative effect of one additional year
cat('#Multiplicative Effect-\n')
exp(coef(model)["age"])

# Percentage change per year
cat('#Change percentage-\n')
print((exp(coef(model)["age"]) - 1) * 100)

print(summary(model)$coefficients)

#4. testing
cat('#Test significant of age -\n')
p_value <- summary(model)$coefficients["age", "Pr(>|z|)"]

if (p_value < 0.05) {
  print("Age is statistically significant")
} else {
  print("Age is not statistically significant")
}

# 5. Calculate predicted claims for age 50
new_data <- data.frame(age = 50)
pred_claims <- predict(model, newdata = new_data, type = "response")
cat(sprintf("Predicted claims for age 50: %.4f\n", pred_claims))

# 6. Examine evidence of overdispersion
residual_deviance <- deviance(model)
df_residual <- df.residual(model)
dispersion_ratio <- residual_deviance / df_residual
p_val_dispersion <- 1 - pchisq(residual_deviance, df = df_residual)

cat(sprintf("Residual Deviance: %.4f on %d d.f.\n", residual_deviance, df_residual))
cat(sprintf("Dispersion parameter estimate: %.4f\n", dispersion_ratio))
cat(sprintf("Goodness-of-fit p-value: %.4f\n", p_val_dispersion))
