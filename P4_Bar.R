marks <- c(70, 80, 65, 90)
subjects <- c("Math", "Science", "English", "Computer")

barplot(marks,
        names.arg = subjects,
        main = "Student Marks",
        xlab = "Subjects",
        ylab = "Marks")
