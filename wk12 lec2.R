library(ggplot2)
ggplot(mtcars, aes(x = drat, y = mpg)) +
  geom_point()

library(ggplot2)

ggplot(mtcars, aes(x = factor(cyl))) +
  geom_bar()


# Assignment 3 - Naheel Al-Haddad 202411124

library(ggplot2)

ggplot(mtcars, aes(x = factor(cyl))) +
  geom_bar()

ggplot(mtcars, aes(x = factor(am))) +
  geom_bar(fill = "coral", alpha = 0.5) +
  theme_classic()

ggplot(mtcars, aes(x = factor(gear), fill = factor(gear))) +
  geom_bar()

ggplot(mtcars, aes(x = factor(cyl))) +
  geom_bar(fill = "coral") +
  theme_classic()

ggplot(mtcars,
       aes(factor(cyl))) +
  geom_bar(fill = "coral",
           alpha = 0.5) + # Intensity of color
  theme_classic()

# Color by group - the fill parameter is in the ggplot and not the geom_bar
ggplot(mtcars, aes(factor(cyl),
                   fill = factor(cyl))) +
  geom_bar()












