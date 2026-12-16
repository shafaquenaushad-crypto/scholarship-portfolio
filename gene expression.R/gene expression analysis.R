data <- read.csv(file.choose(), header = TRUE)
cat("Dimensions of the dataset:", dim(data), "\n")
cat("First few rows of the dataset:\n")
print(head(data))
cat("Column names of the dataset:", colnames(data), "\n")
str(data)
cat("Total missing values in the dataset:", sum(is.na(data)), "\n")
cat("Total duplicated rows in the dataset:", sum(duplicated(data)), "\n")
numeric_data <- data[, sapply(data, is.numeric), drop = FALSE]
cat("Total negative values in numeric data:", sum(as.matrix(numeric_data) < 0, na.rm = TRUE), "\n")
cat("Total zero values in numeric data:", sum(as.matrix(numeric_data) == 0, na.rm = TRUE), "\n")
cat("Summary statistics for numeric data:\n")
print(summary(numeric_data))
if (ncol(numeric_data) > 0) {
  boxplot(numeric_data,
          main = "Gene Expression Distribution",
          xlab = "Samples",
          ylab = "Expression Value",
          las = 2)
} else {
  cat("No numerical columns found in the dataset.\n")
}
