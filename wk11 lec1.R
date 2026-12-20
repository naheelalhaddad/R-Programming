# Analysis of Variance (ANOVA) - mean equality

# When we have 2 vectors, when do I choose between t-test and anova?
# t-test: small sample size
# anova: large sample size

# H0: Mean between groups are identical
# H3: At least, the mean of one group is different

# The F-statistic is used to test if the data are from significantly different populations (different sample means)
# [between-group variability]/[within-group variability]
# [within-group variability] : the values that are identical between the sets

# Graph representation: For the mean to be identical (Overlap), For the mean to be different (Large distribution)
# Low Discrimination (Overlap), High Discrimination (Large Distribution)

# Data Cleaning
library(dplyr)
path = "https://raw.githubusercontent.com/guru99-edu/R-Programming/master/poisons.csv"
# Load data frame but need to edit [%>%]
df = read.csv(path) %>%
select(-X) %>%
mutate(poison = factor(poison, ordered = TRUE)) # To add or change variable
# Factor: Transform the integers into factors(categories) - They have a meaning
glimpse(df) # Output: Column <type> values(separated by commas)

# ANOVA Test
# Step 1: Check the format of the variable poison
levels(df$poison)

# Step 2: Print the summary statistic: count, mean and standard deviation
# Aggregation by factors
df %>%
  group_by(poison) %>% # Calculating for each factor
  summarise( # Calculations as columns in the data frame
    count_poison = n(), # Count
    mean_time = mean(time, na.rm = TRUE), # [na.rm] = remove null values
    sd_time = sd(time, na.rm = TRUE)
  )

# Step 3: Plot a box plot
library(ggplot2)
ggplot(df, aes(x = poison, y = time, fill = poison)) + # [aes] : axis
       geom_boxplot() + # What type of chart?
      geom_jitter(shape = 15, # Point shapes
                  color = 'steelblue', # Point Color
                  position = position_jitter(0.21)) + # The higher the position, the tighter the graph is
  theme_classic() # Background changes

# Step 4: Compute the one-way ANOVA test
# Syntax: aov(formula, data)
anova_one_way = aov(time~poison, data = df) # (Calculate the time based on the poison(factor))
summary(anova_one_way)


# Step 5: Run a pairwise t-test
# Split data into 16 values each and put them in a vector each
# Calculate the mean and sd for each vector
# Then apply paired t-test for the 3 vectors

