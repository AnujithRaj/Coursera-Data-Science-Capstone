
library(ggplot2)
library(dplyr)

# Dataset summary
data_summary <- read.csv("reports/data_summary.csv")

# Create plots folder if needed
if (!dir.exists("plots")) {
  dir.create("plots")
}

# Plot 1: Number of lines
p1 <- ggplot(data_summary,
             aes(x = Dataset, y = Lines, fill = Dataset)) +
  geom_col() +
  labs(
    title = "Number of Lines in Each Dataset",
    x = "Dataset",
    y = "Number of Lines"
  ) +
  theme_minimal()

ggsave("plots/dataset_lines.png", p1,
       width = 8, height = 5)

# Plot 2: Number of words
p2 <- ggplot(data_summary,
             aes(x = Dataset, y = Words, fill = Dataset)) +
  geom_col() +
  labs(
    title = "Word Count by Dataset",
    x = "Dataset",
    y = "Number of Words"
  ) +
  theme_minimal()

ggsave("plots/dataset_words.png", p2,
       width = 8, height = 5)

print(p1)
print(p2)

print("EDA plots created successfully!")
