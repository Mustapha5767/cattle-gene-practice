# Cattle gene expression practice
# Note: this data is SIMULATED. The results are not real findings.

library(tidyverse)

cattle_genes <- read_csv("cattle_genes.csv")

# Question 1: Which gene and cow combinations have FPKM above 40?
cattle_genes %>%
  filter(FPKM > 40)

# Question 2: Which cows have HSP70 or IGF1 with FPKM above 20?
cattle_genes %>%
  filter(gene %in% c("HSP70", "IGF1"), FPKM > 20)

# Question 3: Show only breed and FPKM for the CSN2 gene
cattle_genes %>%
  filter(gene == "CSN2") %>%
  select(breed, FPKM)

# Question 4: Add a log2(FPKM + 1) column
cattle_log <- cattle_genes %>%
  mutate(log2_FPKM = round(log2(FPKM + 1), 2))

print(cattle_log)

# Question 5: Mean and SD for each gene in each breed
breed_summary <- cattle_log %>%
  group_by(gene, breed) %>%
  summarise(mean_FPKM = round(mean(FPKM), 2),
            sd_FPKM = round(sd(FPKM), 2),
            mean_log2 = round(mean(log2_FPKM), 2),
            .groups = "drop")

print(breed_summary)

# Question 6: Sort from highest to lowest mean FPKM
breed_summary %>%
  arrange(desc(mean_FPKM))

# Question 7: Compare the breeds in a bar chart and save it
ggplot(breed_summary, aes(x = gene, y = mean_log2, fill = breed)) +
  geom_col(position = "dodge") +
  labs(title = "Gene expression in two cattle breeds",
       subtitle = "Simulated data",
       x = "Gene",
       y = "Mean log2(FPKM + 1)",
       fill = "Breed") +
  theme_minimal()

ggsave("breed_gene_expression.png", width = 7, height = 4.5, dpi = 300)
