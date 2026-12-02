library(ggplot2)

# 1. Read Dataset
d <- read.csv("Dataset_S1.txt")

# 2. Rescale Pi to per-basepair nucleotide diversity (pi)
d$diversity <- d$Pi / (10 * 1000)

# 3. Calculate window midpoints
d$position <- (d$end + d$start) / 2

# 4. Flag centromeric region (25.8 Mb - 29.7 Mb)
d$cent <- d$start >= 25800000 & d$end <= 29700000

# 5. Print summary statistics
cat("--- Nucleotide Diversity (pi) Summary ---\n")
print(summary(d$diversity))

# 6. Generate and save plot
p <- ggplot(d, aes(x = position, y = diversity, color = cent)) +
  geom_point(alpha = 0.6, size = 1.2) +
  labs(
    title = "Human Chromosome 20 Nucleotide Diversity",
    x = "Genomic Position (bp)",
    y = "Per-basepair Diversity (pi)",
    color = "Centromeric"
  ) +
  theme_minimal()

ggsave("diversity_plot.png", plot = p, width = 8, height = 5, dpi = 300)
cat("\nPlot saved successfully as diversity_plot.png\n")
