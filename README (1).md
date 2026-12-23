# Cattle Gene Expression Practice

**Note:** The data in this project is simulated. The results are not real findings.

## Aim
To practise R by comparing gene expression in Holstein and Boran cattle.

## Data
The file `cattle_genes.csv` has four genes (HSP70, IGF1, MSTN and CSN2) for three Holstein and three Boran cows.

| Column | Meaning |
|---|---|
| gene | Gene name |
| sample_id | Cow ID |
| breed | Holstein or Boran |
| FPKM | Gene expression value |

## Questions
1. Which records have FPKM above 40?
2. Which HSP70 and IGF1 records have FPKM above 20?
3. What are the CSN2 values in each breed?
4. How can high and low values be made easier to compare?
5. What is the average expression of each gene in each breed?
6. Which gene and breed have the highest average expression?
7. How do the two breeds compare on a graph?

## What I Did
- Filtered rows and selected columns
- Added a `log2(FPKM + 1)` column
- Calculated the mean and standard deviation (SD)
- Sorted the results
- Made a bar chart

## Results

| Gene | Holstein mean FPKM | Boran mean FPKM |
|---|---|---|
| CSN2 | 211.30 | 88.47 |
| HSP70 | 13.77 | 48.70 |
| IGF1 | 33.90 | 19.17 |
| MSTN | 8.17 | 14.33 |

![Gene expression by breed](breed_gene_expression.png)

**Graph used:** Side-by-side bar chart. It shows the two breeds next to each other for each gene.

In this simulated data, CSN2 and IGF1 are higher in Holstein cattle. HSP70 and MSTN are higher in Boran cattle.

## Tools
R and tidyverse
