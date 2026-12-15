# Paired t-test 

set.seed(123)
sales_before = rnorm(7, mean = 60000, sd = 50)
sales_after = rnorm(7, mean = 50500, sd = 50)

t.test(sales_before, sales_after, var.equal = TRUE) # Same Distribution

# Assignment (Naheel Al-Haddad - 202411124)
books = rnorm(8, mean = 25, sd = 20)
ai_tools = rnorm(8, mean = 27, sd = 20)

t.test(books, ai_tools, var.equal = TRUE)
