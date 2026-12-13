# H0: NULL hypothesis: The average is the same as the sample used
# H3: True hypothesis: The average is different from the sample used

# 1-Vector (Student-Test)

# Slide Example :
# Suppose you are a company producing cookies
# Each cookie is supposed to contain 10 grams of sugar
# The cookies are produced by a machine that adds the sugar in a bowl before mixing everything
# You believe the machine does not add 10 grams of sugar for each cookie
# If your assumption is true, the machine needs to be fixed
# You stored the level of sugar of thirty cookies

set.seed(123) # Generate random numbers
sugar_cookie = rnorm(30, mean = 9.92, sd = 0.04) # Random Sample (Actual)
head(sugar_cookie) # First 6 values

mu = 10 # Expected Average
t.test(sugar_cookie, mu = 10) 
# If the p-value (Result of t-test) is less than 0.05, you reject the null hypothesis
# If the p-value is greater than 0.05, you reject the H3 Hypothesis

# Example : (Self-Example)
# Suppose you are a fitness coach tracking a new training program 
# Each athlete is supposed to have an average resting heart rate of 60 bpm
# The athletes train using a standardized fitness plan designed to keep their resting heart rate at that target
# We believe the training program does not result in an average resting heart rate of 60 bpm
# If our assumption is true, there is an issue in the training plan (Wrong exercise technique or Wrong plan)
# Sample size : 50

set.seed(123)
heart_rate = rnorm(50, mean = 60.02, sd = 0.02)
head(heart_rate)

mu = 60
t.test(heart_rate, mu = 60)

