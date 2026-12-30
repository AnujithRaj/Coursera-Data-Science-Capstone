Coursera Data Science Capstone

Project Overview

This repository contains my work for the Coursera Data Science Capstone project.

The project explores three English-language datasets — Blogs, News and Twitter — to understand text characteristics and prepare for building a predictive text algorithm.

Objectives

* Explore and inspect the provided datasets.
* Analyze dataset size, line counts and word counts.
* Perform exploratory data analysis (EDA).
* Visualize word distributions across datasets.
* Analyze text samples.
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
│   ├── data_summary.csv
│   ├── text_analysis.csv
│   ├── milestone_report.Rmd
│   └── milestone_report.html
│
├── scripts/
│   ├── 01_data_inspection.R
│   ├── 02_data_visualization.R
│   ├── 03_text_analysis.R
│   └── 04_word_distribution.R
│
└── README.md

Tools & Technologies

* R Programming
* Visual Studio Code
* ggplot2
* dplyr
* tidyr
* readr
* R Markdown
* Pandoc

Completed Work

* Dataset inspection and summary.
* Exploratory data analysis.
* Dataset visualization.
* Text analysis using 1,000 sampled lines from each dataset.
* Word distribution analysis.
* Milestone report generated in HTML format.

Project Status

Milestone 1: Dataset exploration and exploratory analysis completed.

Next Steps:

* Text preprocessing and cleaning.
* Tokenization and n-gram generation.
* Predictive text algorithm development.
* Model evaluation.
* Shiny application development.

How to Generate the Milestone Report

Run the following command from the project root directory:

Rscript -e "rmarkdown::render('reports/milestone_report.Rmd')"

The generated HTML report will be saved inside the reports/ directory.

Author

Anujith