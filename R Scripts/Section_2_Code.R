# Title: Thyroid Disease Prediction Dataset Preprocessing, Exploration, and Visualisation
#
# Description: An R script to preprocess, explore, and visualise the Thyroid Disease Dataset. The script performs the following steps:
#
# 1. Load the dataset and preprocess it by handling missing values, outliers, encoding categorical variables, mapping target values, and scaling numeric features.
# 2. Downsample the negative class to balance the dataset and shuffle the rows.
# 3. Split the dataset into training (60%), validation (20%), and test (20%) sets.
# 4. Save the preprocessed datasets as CSV files.
# 5. Generate visualisations including histograms, density plots, bar plots, boxplots, and a correlation heatmap.
# 6. Save a summary table of the features.

# Load necessary libraries
library(tidyverse)
library(caret)
library(ggplot2)
library(psych)
library(GGally)
library(ggcorrplot)

handle_missing_values <- function(data) {
  # Handles missing values in the dataset by replacing continuous variables with random 
  # values sampled from a normal distribution and categorical variables with the mode.
  #
  # Args:
  #   data: The input dataset.
  #
  # Returns:
  #   The dataset with missing values imputed.

  for (col in colnames(data)) {
    if (is.numeric(data[[col]])) {
      if (any(is.na(data[[col]]))) {
        data[[col]][is.na(data[[col]])] <- runif(
          sum(is.na(data[[col]])), 
          mean(data[[col]], na.rm = TRUE) - sd(data[[col]], na.rm = TRUE), 
          mean(data[[col]], na.rm = TRUE) + sd(data[[col]], na.rm = TRUE)
        )
      }
    } else {
      data[[col]][is.na(data[[col]])] <- names(sort(table(data[[col]]), decreasing = TRUE))[1]
    }
  }
  return(data)
}

handle_outliers <- function(data, numeric_cols, exclude_cols) {
  # Handles outliers in the dataset by removing rows with values beyond 3 standard 
  # deviations from the mean, and age values above 100.
  #
  # Args:
  #   data: The input dataset.
  #   numeric_cols: A vector of numeric column names.
  #   exclude_cols: A vector of column names to exclude from outlier removal.
  #
  # Returns:
  #   The dataset with outliers removed.

  for (col in numeric_cols) {
    if (col %in% colnames(data) && !(col %in% exclude_cols)) {
      data <- data[data[[col]] < (mean(data[[col]], na.rm = TRUE) + 3 * sd(data[[col]], na.rm = TRUE)), ]
    }
  }
  data <- data[data$age <= 100, ]
  return(data)
}

map_target <- function(data) {
  # Maps the original target values to numerical values for classification, 
  # where 0 represents a negative case, 1 represents Hyperthyroidism, and 2 
  # represents Hypothyroidism.
  #
  # Args:
  #   data: The input dataset.
  #
  # Returns:
  #   The dataset with the target values mapped to numerical values.

  target_map <- c(
    "-" = 0, "A" = 1, "AK" = 1, 
    "B" = 1, "C" = 1, "C|I" = 1, 
    "D" = 1, "D|R" = 1, "E" = 2, 
    "F" = 2, "FK" = 2, "G" = 2, 
    "GK" = 2, "GI" = 2, "GKJ" = 2, 
    "H|K" = 2
  )
  data$target <- target_map[data$target]
  data <- data[!is.na(data$target), ]  # Drop unmapped or missing target rows
  return(data)
}

encode_categorical <- function(data) {
  # Encodes categorical variables in the dataset to numerical values.
  #
  # Args:
  #   data: The input dataset.
  #
  # Returns:
  #   The dataset with categorical variables encoded.

  data$sex[data$sex == ""] <- "F"
  data$sex <- ifelse(data$sex == "F", 0, ifelse(data$sex == "M", 1, NA))
  data$sex <- as.integer(data$sex)
  
  binary_cols <- c("on_thyroxine", "query_on_thyroxine", "on_antithyroid_meds", 
                   "sick", "pregnant", "thyroid_surgery", "I131_treatment", 
                   "query_hypothyroid", "query_hyperthyroid", "lithium", 
                   "goitre", "tumor", "hypopituitary", "psych")
  for (col in binary_cols) {
    if (col %in% colnames(data)) {
      data[[col]] <- ifelse(data[[col]] == "t", 1, ifelse(data[[col]] == "f", 0, NA))
    }
  }
  return(data)
}

preprocess_dataset <- function(data, numeric_cols) {
  # Preprocesses the dataset by encoding categorical variables, handling missing values,
  # removing outliers, mapping target values, and creating new features.
  #
  # Args:
  #   data: The input dataset.
  #   numeric_cols: A vector of numeric column names.
  #
  # Returns:
  #   The preprocessed dataset.

  data <- encode_categorical(data)
  data <- handle_missing_values(data)
  
  exclude_cols <- c("TSH_T3", "FTI_Ratio")
  data <- handle_outliers(data, numeric_cols, exclude_cols)
  
  data <- map_target(data)
  data <- data[, !(colnames(data) %in% c("TBG", "patient_id", "TSH_measured", "T3_measured", "TT4_measured", "T4U_measured", "FTI_measured", "TBG_measured", "referral_source"))]
  
  if ("TSH" %in% colnames(data) & "T3" %in% colnames(data)) {
    data$TSH_T3 <- data$TSH * data$T3
  }
  
  if ("TT4" %in% colnames(data) & "FTI" %in% colnames(data)) {
    data$FTI_Ratio <- data$TT4 / data$FTI
  }
  
  data <- na.omit(data)
  return(data)
}

save_csv <- function(data, filename) {
  # Saves the dataset to a CSV file.
  #
  # Args:
  #   data: The input dataset.
  #   filename: The name of the CSV file to save.

  if (file.exists(filename)) {
    file.remove(filename)  # Remove the file if it exists
  }
  write.csv(data, filename, row.names = FALSE)
}

# The numeric columns in the dataset
numeric_cols <- c("TSH", "T3", "TT4", "T4U", "FTI")

# Load the dataset
if (!file.exists("thyroidDF.csv")) {
  stop("Dataset file not found. Please check the file path.")
}
dataset <- read.csv("thyroidDF.csv", stringsAsFactors = FALSE)

# Explore missing values and frequencies before preprocessing
missing_values <- colSums(is.na(dataset))
missing_percentages <- (missing_values / nrow(dataset)) * 100
missing_summary <- data.frame(
  Column = names(missing_values),
  Missing_Count = missing_values,
  Missing_Percentage = round(missing_percentages, 2)
)

print("Summary of Missing Values:")
print(missing_summary)

# Explore unique values in categorical variables
categorical_vars <- names(dataset)[sapply(dataset, is.character)]
for (col in categorical_vars) {
  cat(paste("Frequencies for", col, ":\n"))
  print(table(dataset[[col]], useNA = "ifany"))
  cat("\n")
}

# Preprocess the dataset
dataset <- preprocess_dataset(dataset, numeric_cols)

# Scale numeric columns
numeric_cols <- c(numeric_cols, "TSH_T3", "FTI_Ratio")
numeric_cols <- setdiff(numeric_cols, "sex")
dataset[numeric_cols] <- scale(dataset[numeric_cols])

# Downsample negatives and shuffle
dataset_negative <- dataset[dataset$target == 0, ]
dataset_non_negative <- dataset[dataset$target != 0, ]
dataset_negative_downsampled <- dataset_negative[sample(nrow(dataset_negative), 600), ]
dataset <- rbind(dataset_negative_downsampled, dataset_non_negative)
dataset <- dataset[sample(nrow(dataset)), ]

# Split into train (60%), validation (20%), and test (20%)
set.seed(123)
train_size <- floor(0.6 * nrow(dataset))
val_size <- floor(0.2 * nrow(dataset))
test_size <- nrow(dataset) - train_size - val_size

train_data <- dataset[1:train_size, ]
val_data <- dataset[(train_size + 1):(train_size + val_size), ]
test_data <- dataset[(train_size + val_size + 1):nrow(dataset), ]

print_class_counts <- function(data, dataset_name) {
  # Prints the class distribution for the dataset.
  #
  # Args:
  #   data: The input dataset.
  #   dataset_name: The name of the dataset.

  cat(paste("Class distribution in", dataset_name, "dataset:\n"))
  print(table(data$target))
  cat("\n")
}

# Print class distribution for each dataset
print_class_counts(train_data, "training")
print_class_counts(val_data, "validation")
print_class_counts(test_data, "test")

# Save datasets
save_csv(train_data, "train_data.csv")
save_csv(val_data, "val_data.csv")
save_csv(test_data, "test_data.csv")

generate_plots <- function(data, numeric_cols, cat_cols) {
  # Generates histograms, density plots, bar plots, and boxplots.
  #
  # Args:
  #   data: The input dataset.
  #   numeric_cols: A vector of numeric column names.
  #   cat_cols: A vector of categorical column names.

  for (col in numeric_cols) {
    print(
      data %>%
        ggplot(aes_string(x = col)) +
        geom_histogram(bins = 30, fill = "#031a66", color = "black") +
        theme_minimal(base_size = 12) +
        theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
        labs(title = paste("Histogram for", col), x = col, y = "Count")
    )
    print(
      data %>%
        ggplot(aes_string(x = col)) +
        geom_density(fill = "#031a66", alpha = 0.5) +
        theme_minimal(base_size = 12) +
        labs(title = paste("Density Plot for", col), x = col, y = "Density")
    )
  }
  
  if (length(cat_cols) > 0) {
    for (col in cat_cols) {
      print(
        data %>%
          ggplot(aes_string(x = col)) +
          geom_bar(fill = "#031a66", color = "black") +
          theme_minimal(base_size = 12) +
          theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
          labs(title = paste("Bar Plot for", col), x = col, y = "Count")
      )
    }
  }
  
  print(
    data %>%
      gather(key = "Variable", value = "Value", all_of(numeric_cols)) %>%
      ggplot(aes(x = Variable, y = Value)) +
      geom_boxplot(fill = "#031a66") +
      theme_minimal(base_size = 12) +
      theme(axis.text.x = element_text(angle = 90, hjust = 1)) +
      labs(title = "Boxplots of Numeric Variables", x = "Variable", y = "Value")
  )
}

generate_plots(train_data, numeric_cols, colnames(dataset)[!colnames(dataset) %in% numeric_cols])

# Correlation matrix
corr_matrix <- cor(train_data[numeric_cols], use = "complete.obs")
print(ggcorrplot(corr_matrix, method = "circle", lab = TRUE, title = "Correlation Heatmap"))

# Summary table
summary_table <- data.frame(
  Feature = c(numeric_cols),
  Transformation = c(rep("Normalized", length(numeric_cols))),
  Description = "Prepared for ML"
)

# Save summary table
save_csv(summary_table, "feature_summary.csv")

print("Feature summary table saved as feature_summary.csv")
print("Training, validation, and test datasets saved as train_data.csv, val_data.csv, and test_data.csv.")
