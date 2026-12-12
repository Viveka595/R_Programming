# Create the dataset
house <- data.frame(
  Area = c(900, 1100, 1200, 1400, 1500,1700, 1800, 2000, 2200, 2400),
  Bedrooms = c(2, 2, 3, 3, 3, 4, 4, 4, 5, 5),
  Age = c(15, 10, 8, 7, 5, 6, 4, 3, 2, 1),
  Price = c(32, 40, 45, 52, 58, 65, 70, 78, 88, 96)
)
print(house)
model <- lm(Price ~ Area + Bedrooms + Age, data = house)

cat('#Model(MLR) Summary-\n')
print(summary(model))

cat('#Obtain R.sqr-\n')
print(summary(model)$r.squared)

cat('#Adjusted R.sqr-\n')
print(summary(model)$adj.r.squared)


par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))

cat('#Prediction on given data-\n')
new_house <- data.frame(
  Area = 1600,
  Bedrooms = 3,
  Age = 5
)
print(predict(model, newdata = new_house))
