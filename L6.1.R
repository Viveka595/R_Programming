student <- data.frame(
  Score = c(42, 48, 51, 55, 58, 62,65, 68, 72, 75, 80, 85),
  Admission = c(0, 0, 0, 0, 1, 1,1, 1, 1, 1, 1, 1)
)
cat('#Data-\n')
print(student)

cat('#LogisticR. Using glm() summary-\n')
model <- glm( Admission ~ Score, data = student, family = binomial(link = "logit"),control = glm.control(maxit = 50))
print(summary(model))

cat('#Estimated Cofficient-\n')
print(coef(model))

cat('#Predicted Probabilities-\n')
student$Probability <- predict( model, type = "response")
print(student)

cat('#Probability of admission for a student scoring 60-\n')
new_student <- data.frame(Score = 60)

probability <- predict(
  model,
  newdata = new_student,
  type = "response"
)

print(probability)

cat('#Classify students using a probability cutoff of 0.5-\n')
student$Predicted_Admission <- ifelse(
  student$Probability >= 0.5, 1, 0
)

print(student)

cat('#Confusion matrix-\n')
confusion_matrix <- table(
  Actual = student$Admission,
  Predicted = student$Predicted_Admission
)

print(confusion_matrix)
