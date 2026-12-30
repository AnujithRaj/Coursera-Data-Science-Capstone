
# ==========================================
# 05 - Text Preprocessing
# Data Science Capstone Project
# ==========================================

library(tidyverse)
library(tidytext)
library(stringr)

# 1. Load datasets
blogs <- read_lines("data/en_US.blogs.txt")
news <- read_lines("data/en_US.news.txt")
twitter <- read_lines("data/en_US.twitter.txt")

# 2. Display dataset information
cat("Blogs lines:", length(blogs), "\n")
cat("News lines:", length(news), "\n")
cat("Twitter lines:", length(twitter), "\n")

# 3. Clean text
clean_text <- function(text) {
  text <- str_to_lower(text)
  text <- str_replace_all(text, "http\\S+|www\\S+", " ")
  text <- str_replace_all(text, "[^a-z\\s']", " ")
  text <- str_squish(text)
  return(text)
}

# 4. Apply cleaning to sample data
blogs_clean <- clean_text(head(blogs, 1000))
news_clean <- clean_text(head(news, 1000))
twitter_clean <- clean_text(head(twitter, 1000))

# 5. Display sample cleaned text
cat("\nCleaned Blog Sample:\n")
print(head(blogs_clean, 5))

cat("\nCleaned News Sample:\n")
print(head(news_clean, 5))

cat("\nCleaned Twitter Sample:\n")
print(head(twitter_clean, 5))

# 6. Save cleaned sample datasets
write_csv(
  tibble(text = blogs_clean),
  "reports/blogs_clean_sample.csv"
)

write_csv(
  tibble(text = news_clean),
  "reports/news_clean_sample.csv"
)

write_csv(
  tibble(text = twitter_clean),
  "reports/twitter_clean_sample.csv"
)

cat("\nText preprocessing completed successfully!\n")
