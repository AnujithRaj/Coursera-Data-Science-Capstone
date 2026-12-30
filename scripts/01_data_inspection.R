 
# Coursera Data Science Capstone
# Step 1: Data Inspection

library(dplyr)

# Define file paths
files <- c(
  blogs = "data/en_US.blogs.txt",
  news = "data/en_US.news.txt",
  twitter = "data/en_US.twitter.txt"
)

# Function to inspect each file
inspect_file <- function(file_path, dataset_name) {

  con <- file(file_path, open = "r")

  total_lines <- 0
  total_words <- 0
  total_characters <- 0
  sample_lines <- character()

  repeat {
    lines <- readLines(con, n = 10000, warn = FALSE)

    if (length(lines) == 0) break

    total_lines <- total_lines + length(lines)

    total_words <- total_words +
      sum(lengths(strsplit(lines, "\\s+")))

    total_characters <- total_characters +
      sum(nchar(lines))

    if (length(sample_lines) < 5) {
      sample_lines <- c(
        sample_lines,
        head(lines, 5 - length(sample_lines))
      )
    }
  }

  close(con)

  data.frame(
    Dataset = dataset_name,
    Lines = total_lines,
    Words = total_words,
    Characters = total_characters,
    File_Size_MB = round(
      file.info(file_path)$size / 1024^2, 2
    )
  )
}

# Inspect all three datasets
results <- bind_rows(
  lapply(names(files), function(name) {
    inspect_file(files[[name]], name)
  })
)

# Display summary
print(results)

# Save summary
write.csv(
  results,
  "reports/data_summary.csv",
  row.names = FALSE
)

print("Data inspection completed successfully!")
