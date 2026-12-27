# Chi-Square
# Relation between 2 categorical variables
# Contingency Table

library(readxl)
data_frame <- read.csv("https://goo.gl/j6lRXD")
data = table(data_frame$treatment, data_frame$improvement) # The proportion table
data

chisq.test(data_frame$treatment, data_frame$improvement, correct=FALSE)
# [correct = FALSE] : turns off Yates' Continuity Correction
# p-value = 0.01841 - The 2 values relate to each other (H1; reject H0)
# Dependent - The people who took the drug & who improved are dependent

# Professor Example 1
st_id <- c(1:8)
t_course <- c("yes", "yes", "no", "yes", "no", "no", "yes", "yes")
pass <- c("pass", "fail", "fail", "pass", "fail", "pass", "pass", "fail")

df <- data.frame(st_id, t_course, pass)
print(df)

table2 <- table(df$t_course, df$pass)
print(table2)

chisq.test(df$t_course, df$pass, correct = FALSE)

# p-value = 0.4652 - The 2 values relate to each other (H1; reject H0)
# Dependent - Course Taken & Passing grade are dependent

# Professor Example 2
st_id = c(1:8)
t_course = c("yes", "yes", "no", "yes", "no", "no", "yes", "yes")
pass = c(75, 60, 40, 80, 48, 60, 70, 60)

df2 = data.frame(st_id, t_course, pass)
data = df2

data$pass[df2$pass > 50] = "yes"
data$pass[df2$pass <= 50] = "no"

table3 = table(data$t_course, data$pass)
table3

chisq.test(data$t_course, data$pass, correct = FALSE)
table3 <- table(data$t_course, data$pass)
table3

chisq.test(data$t_course, data$pass, correct = FALSE)
# p-value = 0.03501 - The 2 values relate to each other (H1; reject H0)
# Dependent - Course Taken & Passing grade are dependent

data("mtcars")
table4 = table(mtcars$carb, mtcars$cyl)
table4

chisq.test(mtcars$carb, mtcars$cyl)
# p-value = 0.006632 - The 2 values relate to each other (H1; reject H0)
# Dependent - Carb & cyl are dependent
