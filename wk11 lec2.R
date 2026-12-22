# Chi-Square test
# 2 categorical variables that have a significant correlation [same population]
# Correlation is usually between 2 quantitative variables or qualitative ordinal variables
# [-1] : Negative correlation
# [0] : No correlation (Both Variables are independent)
# [1] : Positive correlation 
# [0 > x > 1] : Weak-Moderate-High Positive correlation
# [-1 < x < 0] : Weak-Moderate-High Negative correlation

mtcars
library(tidyverse)
data = mtcars %>%
  select(-vs, -am) # Select all the data other than vs and am
data

cor(data$hp, data$mpg) # -0.7761684 -> Strong Negative Correlation
round(cor(data), digits = 2) # Correlate every single column with all the columns
# The result is a symmetric matrix (as results)


library(ggplot2)
ggplot(data) + aes(x = hp, y = mpg) + geom_point(colour = "#0c4c8a") + theme_minimal() # Customizing
plot(data$hp, data$mpg) # Simpler method to present the correlation

# Heat map (White or not visible means they are independent)
library(corrplot)
corrplot(cor(data),
         method = "number", # Parameters : [“circle”, “square”, “ellipse”, “number”, “shade”, “color”, “pie”]
         type = "upper" # Shows only the upper side [lower, full]
)

# Assignment 2 - Naheel Al-Haddad
data2 = mtcars %>%
  select(-vs, -am)

ggplot(data2) + 
  aes(x = wt, y = drat) + 
  geom_point(colour = "#0c4c8a") + 
  theme_minimal()

cor(data2$wt, data2$drat)

plot(data2$wt, data2$drat)


