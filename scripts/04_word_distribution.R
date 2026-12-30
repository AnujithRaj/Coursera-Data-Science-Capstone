
library(ggplot2)

# Read sample data
blogs <- readLines("data/en_US.blogs.txt",
                   n = 1000, warn = FALSE)

news <- readLines("data/en_US.news.txt",
                  n = 1000, warn = FALSE)

twitter <- readLines("data/en_US.twitter.txt",
                     n = 1000, warn = FALSE)

# Count words in each line
count_words <- function(x) {
  lengths(strsplit(trimws(x), "\\s+"))
}

# Combine results
word_data <- data.frame(
  Words = c(
    count_words(blogs),
    count_words(news),
    count_words(twitter)
  ),
  Dataset = rep(
    c("Blogs", "News", "Twitter"),
    each = 1000
  )
)

# Create histogram
p <- ggplot(word_data,
            aes(x = Words, fill = Dataset)) +
  geom_histogram(bins = 30, alpha = 0.7) +
  facet_wrap(~Dataset, scales = "free") +
  labs(
    title = "Word Distribution Across Datasets",
    x = "Words per Line",
    y = "Frequency"
  ) +
  theme_minimal()

# Save plot
ggsave(
  "plots/word_distribution.png",
  p,
  width = 10,
  height = 6
)

print(p)

print("Word distribution plot created!")
