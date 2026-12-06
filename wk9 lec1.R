df = read.csv(r"(C:\Users\ASU\Documents\R Programming\archive\CardioGoodFitness.csv)", stringsAsFactors = FALSE)
print(head(df)) # Prints the first 6 rows

# Central Tendency - Mode, Median, Median
# Median and mean were covered previously

library(modeest)
mode = mfv(df$Age) # Most Frequent Value
mode