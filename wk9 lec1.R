# types of data in statistics:
  # numerical
    # discrete - countable items (e.g. number of people)
    # continuous - uncountable measurements (e.g. temperature)
  # categorical (values can be separated into categories)
  # ordinal (naturally ordered values)

df = read.csv(r"(C:\Users\ASU\Documents\R Programming\archive\CardioGoodFitness.csv)", stringsAsFactors = FALSE)
print(head(df)) # Prints the first 6 rows

# Central Tendency - Mode, Median, Median
# Median and mean were covered previously

library(modeest)
mode = mfv(df$Age) # Most Frequent Value
mode
