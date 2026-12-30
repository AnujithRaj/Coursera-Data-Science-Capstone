Coursera Data Science Capstone

Project Overview

This repository contains my work for the Coursera Data Science Capstone project.

The project explores three English-language datasets — Blogs, News, and Twitter — to understand text characteristics and develop a predictive text algorithm.

The main objective is to analyze text data, perform preprocessing, generate n-grams, and eventually build an interactive Shiny application for next-word prediction.

Objectives

* Explore and inspect the provided datasets.
* Analyze dataset size, line counts, and word counts.
* Perform Exploratory Data Analysis (EDA).
* Visualize word distributions across datasets.
* Analyze text samples.
* Clean and preprocess text data.
* Generate unigram, bigram, and trigram frequencies.
* Develop a predictive text algorithm.
* Build an interactive Shiny application.

Project Structure

Coursera-Data-Science-Capstone/
│
├── data/
│   ├── en_US.blogs.txt
│   ├── en_US.news.txt
│   └── en_US.twitter.txt
│
├── plots/
│   ├── dataset_lines.png
│   ├── dataset_words.png
│   └── word_distribution.png
│
├── reports/
│   ├── ngrams/
│   │   ├── unigrams.csv
│   │   ├── bigrams.csv
│   │   └── trigrams.csv
│   ├── blogs_clean_sample.csv
│   ├── news_clean_sample.csv
│   ├── twitter_clean_sample.csv
│   ├── data_summary.csv
│   ├── text_analysis.csv
│   ├── milestone_report.Rmd
│   └── milestone_report.html
│
├── scripts/
│   ├── 01_data_inspection.R
│   ├── 02_data_visualization.R
│   ├── 03_text_analysis.R
│   ├── 04_word_distribution.R
│   ├── 05_text_preprocessing.R
│   └── 06_ngram_analysis.R
│
├── README.md
└── .gitignore

Tools & Technologies

* R Programming
* Visual Studio Code
* ggplot2
* dplyr
* tidyr
* readr
* stringr
* tidytext
* R Markdown
* Pandoc

Completed Work

1. Dataset Inspection

* Downloaded and inspected the three English-language datasets.
* Analyzed the number of lines, words, and file sizes.

2. Exploratory Data Analysis

* Compared dataset sizes.
* Generated visualizations for line counts and word counts.
* Analyzed word-length distributions.

3. Text Analysis

* Examined 1,000 sampled lines from each dataset.
* Calculated average and maximum words per line.
* Identified differences between Blogs, News, and Twitter text.

4. Text Preprocessing

* Converted text into lowercase.
* Removed unnecessary punctuation.
* Removed unwanted characters.
* Generated cleaned text samples.

5. N-gram Analysis

* Generated unigram frequencies.
* Generated bigram frequencies.
* Generated trigram frequencies.
* Saved the results as CSV files.

6. Milestone Report

* Created an R Markdown milestone report.
* Included dataset summaries and exploratory visualizations.
* Generated an HTML report.

Project Status

Milestone	Status
Dataset Exploration	Completed
Exploratory Data Analysis	Completed
Text Analysis	Completed
Text Preprocessing	Completed
N-gram Generation	Completed
Predictive Text Algorithm	Pending
Model Evaluation	Pending
Shiny Application	Pending

Next Steps

1. Analyze the most frequent unigrams, bigrams, and trigrams.
2. Develop a next-word prediction algorithm.
3. Implement backoff strategies for unknown n-grams.
4. Evaluate prediction accuracy.
5. Build an interactive Shiny application.
6. Finalize project documentation.

How to Generate the Milestone Report

Run the following command from the project root directory:

Rscript -e "rmarkdown::render('reports/milestone_report.Rmd')"

The generated HTML report will be saved inside the reports/ directory.

Author

Ajit Kumar

Coursera Data Science Capstone Project