# Data
advertising <- c(10, 12, 15, 18, 20, 22, 25, 28, 30, 35)
sales <- c(25, 28, 32, 35, 39, 42, 48, 51, 56, 63)

data <- data.frame(advertising, sales)

# Fit the regression model
model <- lm(sales ~ advertising, data = data)

# Display the regression results
cat('#Summary of model-\n')
summary(model)
anova(model)


# Residuals versus fitted values
plot(fitted(model), residuals(model),
     main = "Residuals vs Fitted Values",
     xlab = "Fitted Values",
     ylab = "Residuals",
     pch = 19,
     col = "blue")

abline(h = 0, col = "red", lty = 2)

# Normal Q-Q plot
qqnorm(residuals(model),
       main = "Normal Q-Q Plot of Residuals")
qqline(residuals(model), col = "red")

# Display residual values
cat('#Residuals value-\n')
print(residuals(model))

#check
cat('#Normality check of residual-\n')
print(shapiro.test(residuals(model)))

# Predict sales when advertising = 27 (₹27,000)
cat('#Prediction on given data(Rs.27,000)-\n')
new_data <- data.frame(advertising = 27)
prediction <- predict(model, newdata = new_data)

# Display predicted sales
cat('##Predicted sales-\n')
print(prediction)

# Convert to rupees
cat('##Predicted rupees-\n')
predicted_sales_rupees <- prediction * 1000
print(predicted_sales_rupees)
