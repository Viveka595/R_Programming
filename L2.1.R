A <- matrix(c(2, 4, 6,
              1, 3, 5,
              7, 8, 9),
            nrow = 3, byrow = TRUE)

B <- matrix(c(1, 2, 3,
              4, 5, 6,
              7, 8, 10),
            nrow = 3, byrow = TRUE)

C <- matrix(c(12, 9, 24), ncol = 1)

cat('#A =\n')
print(A)
cat('#B =\n')
print(B)
cat('#C =\n')
print(C)

# Combine A and B column-wise
cat('# cbind of A & B =\n')
column_join <- cbind(A, B)
print(column_join)

# Combine A and B row-wise
cat('# rbind of A & B =\n')
row_join <- rbind(A, B)
print(row_join)

# Create a data frame from the column-wise result
cat('# DataFrame of cbind of A & B =\n')
df <- as.data.frame(column_join)
print(df)

cat('# A + B =\n')
print(A + B)
cat('#  A - B =\n')
print(A - B)

# Matrix multiplication
print('A*B')
print(A %*% B)
print('B*A')
print(B %*% A)

cat('#Transpose of A =')
print(t(A))

cat('|A| =',det(A),'\n')
cat('|B| =',det(B),'\n')

if (det(A) != 0) {
  A_inv <- solve(A)
  print(A_inv)
  print(A %*% A_inv)
} else {
  print("Inverse of A does not exist")
}

eigen_result <- eigen(A)

# Eigenvalues
cat('#Eigenvalues of A =\n')
print(eigen_result$values)

# Eigenvectors (columns)
cat('#Eigenvectors of A =\n')
print(eigen_result$vectors)

cat('#Rank of A =',qr(A)$rank,'\n')

C <- matrix(c(12, 9, 24), ncol = 1)

# Check ranks to determine whether AX = C is consistent
rank_A <- qr(A)$rank
rank_augmented <- qr(cbind(A, C))$rank

if (rank_A == rank_augmented) {
  print(" System is consistent")
  cat(" Solutions: x = t, y = 3 - 2*t, z = t\n (here t is any real number.)\n")
} else {
  print("No solution")
}
