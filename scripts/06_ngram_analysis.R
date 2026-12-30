
library(tidyverse)
library(tidytext)

# Create output folder
dir.create("reports/ngrams", showWarnings = FALSE)

# Read cleaned datasets
blogs <- read_csv("reports/blogs_clean_sample.csv",
                  show_col_types = FALSE)

news <- read_csv("reports/news_clean_sample.csv",
                 show_col_types = FALSE)

twitter <- read_csv("reports/twitter_clean_sample.csv",
                    show_col_types = FALSE)

# Combine all datasets
all_text <- bind_rows(
  blogs %>% mutate(dataset = "Blogs"),
  news %>% mutate(dataset = "News"),
  twitter %>% mutate(dataset = "Twitter")
) %>%
  filter(!is.na(text), text != "")

# Function to generate n-grams
generate_ngrams <- function(data, n) {
  data %>%
    unnest_tokens(
      output = ngram,
      input = text,
      token = "ngrams",
      n = n
    ) %>%
    count(dataset, ngram, sort = TRUE)
}

# Generate unigram, bigram and trigram
unigrams <- generate_ngrams(all_text, 1)
bigrams  <- generate_ngrams(all_text, 2)
trigrams <- generate_ngrams(all_text, 3)

# Save results
write_csv(unigrams, "reports/ngrams/unigrams.csv")
write_csv(bigrams, "reports/ngrams/bigrams.csv")
write_csv(trigrams, "reports/ngrams/trigrams.csv")

# Display top 10 bigrams
cat("\nTop 10 Bigrams:\n")

print(
  bigrams %>%
    group_by(dataset) %>%
    slice_max(n, n = 10, with_ties = FALSE)
)

cat("\nN-gram analysis completed successfully!\n")
