if (!require("BiocManager", quietly = TRUE)) install.packages("BiocManager")
if (!require("tidyverse", quietly = TRUE)) install.packages("tidyverse")

library(Biostrings)
library(tidyverse)

dna_seq <- DNAString("ATGCCGTAGCCTGA")
print(paste("Original DNA:", dna_seq))



protein <- translate(dna_seq)
print(paste("Protein Sequence:", protein))


rev_comp <- reverseComplement(dna_seq)
print(paste("Reverse Complement:", rev_comp))


gc_perc <- letterFrequency(dna_seq, letters = "GC", as.prob = TRUE) * 100
print(paste("GC Content:", round(gc_perc, 2), "%"))




gene_data <- data.frame(
  gene = c("TP53", "BRCA1", "EGFR", "MYC", "PTEN", "GAPDH"),
  expression = c(12.5, 45.2, 8.9, 33.1, 2.4, 105.0),
  p_value = c(0.01, 0.002, 0.45, 0.001, 0.04, 0.99),
  type = c("Tumor", "Tumor", "Normal", "Tumor", "Normal", "Control")
)

significant_genes <- gene_data %>% 
  filter(p_value < 0.05)

significant_genes <- significant_genes %>% 
  mutate(log_exp = log2(expression))



significant_genes <- significant_genes %>% 
  arrange(desc(log_exp))

print("Significant Genes (Sorted):")
print(significant_genes)

seq_set <- DNAStringSet(c(
  "ATGCGT", "ATGCGC", "ATGCGG", "ATGCGA", "ATGCGC", "ATGCGT"
))

names(seq_set) <- gene_data$gene

seq_info <- data.frame(
  gene = names(seq_set),
  sequence = as.character(seq_set),
  width = width(seq_set)
)

final_combined_data <- left_join(gene_data, seq_info, by = "gene")

print("Combined Gene Expression and Sequence Data:")
print(final_combined_data)

group_summary <- gene_data %>% 
  group_by(type) %>% 
  summarise(
    avg_expression = mean(expression),
    gene_count = n()
  )

print("Group Summary Statistics:")
print(group_summary)
