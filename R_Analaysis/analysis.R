data <- read.csv(file.choose())

dim(data)
head(data)
colnames(data)

colSums(is.na(data))

significant_genes <- data[
  data$adj.P.Val < 0.05, ]

dim(significant_genes)
head(significant_genes)

write.csv(significant_genes,
          "Significant_Genes.csv",
          row.names = FALSE)

upregulated <- significant_genes[
  significant_genes$logFC > 0, ]

head(upregulated)

write.csv(upregulated,
          "Upregulated_Genes.csv",
          row.names = FALSE)

downregulated <- significant_genes[
  significant_genes$logFC < 0, ]

head(downregulated)

write.csv(downregulated,
          "Downregulated_Genes.csv",
          row.names = FALSE)

top_up <- upregulated[
  order(-upregulated$logFC), ]

top_up <- head(top_up, 10)

print(top_up)

top_down <- downregulated[
  order(downregulated$logFC), ]

top_down <- head(top_down, 10)

print(top_down)

plot(data$logFC,
     -log10(data$adj.P.Val),
     main = "Breast Cancer Volcano Plot",
     xlab = "Log Fold Change",
     ylab = "-Log10 Adjusted P-value",
     pch = 20)

abline(h = -log10(0.05), lty = 2)
abline(v = 0, lty = 2)

gene_counts <- c(
  nrow(upregulated),
  nrow(downregulated)
)

barplot(gene_counts,
        names.arg = c("Upregulated",
                      "Downregulated"),
        main = "Gene Expression Analysis",
        xlab = "Gene Regulation",
        ylab = "Number of Genes")

png("Volcano_Plot.png")

plot(data$logFC,
     -log10(data$adj.P.Val),
     main = "Breast Cancer Volcano Plot",
     xlab = "Log Fold Change",
     ylab = "-Log10 Adjusted P-value",
     pch = 20)

abline(h = -log10(0.05), lty = 2)
abline(v = 0, lty = 2)

dev.off()

png("Gene_Regulation_Plot.png")

barplot(gene_counts,
        names.arg = c("Upregulated",
                      "Downregulated"),
        main = "Gene Expression Analysis",
        ylab = "Number of Genes")

dev.off()

cat("Total genes:", nrow(data), "\n")

cat("Significant genes:",
    nrow(significant_genes), "\n")

cat("Upregulated genes:",
    nrow(upregulated), "\n")

cat("Downregulated genes:",
    nrow(downregulated), "\n")

cat("Analysis completed successfully!")
