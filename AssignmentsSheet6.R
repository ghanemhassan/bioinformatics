if (!require("BiocManager", quietly = TRUE)) install.packages("BiocManager")
if (!require("tidyverse", quietly = TRUE)) install.packages("tidyverse")

library(Biostrings)
library(tidyverse)


wt_seq  <- "ATGCGTACGGT"
mut_seq <- "ATGCCTACGGT"



alignment <- pairwiseAlignment(
  pattern = wt_seq,
  subject = mut_seq,
  type = "global"
)

alignment

score(alignment)

matches <- sum(strsplit(wt_seq, "")[[1]] ==
                 strsplit(mut_seq, "")[[1]])

similarity_percent <- (matches / nchar(wt_seq)) * 100

cat("Similarity Percentage =", similarity_percent, "%\n")



set.seed(123)

counts <- matrix(
  sample(0:20, 48, replace = TRUE),
  nrow = 12,
  ncol = 4
)

rownames(counts) <- paste0("Gene", 1:12)
colnames(counts) <- paste0("Sample", 1:4)

counts[3,1] <- NA
counts[8,4] <- NA

cat("Original Counts Matrix:\n")
print(counts)




gene_totals <- rowSums(counts, na.rm = TRUE)

filtered_counts <- counts[gene_totals > 10, ]

cat("\nFiltered Matrix:\n")
print(filtered_counts)




na_count <- sum(is.na(filtered_counts))

cat("\nNumber of Missing Values =", na_count, "\n")



for(i in 1:nrow(filtered_counts)) {
  
  row_mean <- mean(filtered_counts[i, ], na.rm = TRUE)
  
  filtered_counts[i, is.na(filtered_counts[i, ])] <- row_mean
}

cat("\nMatrix After NA Replacement:\n")
print(filtered_counts)




library_sizes <- colSums(filtered_counts)

cpm <- sweep(filtered_counts, 2, library_sizes, "/") * 1e6

cat("\nCPM Normalized Data:\n")
print(cpm)


log_data <- log2(cpm + 1)

cat("\nLog2 Transformed Data:\n")
print(log_data)


zscore_data <- t(scale(t(log_data)))

cat("\nZ-score Scaled Data:\n")
print(zscore_data)


par(mfrow = c(1,2))

boxplot(
  filtered_counts,
  main = "Raw Data",
  col = "lightblue"
)

boxplot(
  zscore_data,
  main = "Processed Data",
  col = "lightgreen"
)

par(mfrow = c(1,1))
