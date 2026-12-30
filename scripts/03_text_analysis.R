
library(ggplot2)
library(dplyr)

# Read sample text from each dataset
blogs <- readLines(
  "data/en_US.blogs.txt",
  n = 1000,
  warn = FALSE
)

news <- readLines(
  "data/en_US.news.txt",
  n = 1000,
  warn = FALSE
)

twitter <- readLines(
  "data/en_US.twitter.txt",
  n = 1000,
  warn = FALSE
)

# Calculate words per line
count_words <- function(x) {
  lengths(strsplit(trimws(x), "\\s+"))
}

# Create analysis table
text_stats <- data.frame(
  Dataset = c("Blogs", "News", "Twitter"),
  Sample_Lines = c(
    length(blogs),
    length(news),
    length(twitter)
  ),
  Average_Words = c(
    mean(count_words(blogs)),
    mean(count_words(news)),
    mean(count_words(twitter))
  ),
  Max_Words = c(
    max(count_words(blogs)),
    max(count_words(news)),
    max(count_words(twitter))
  )
)

print(text_stats)

# Save results
write.csv(
  text_stats,
  "reports/text_analysis.csv",
  row.names = FALSE
)

print("Text analysis completed successfully!")
