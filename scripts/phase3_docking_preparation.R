#Phase 3 Dpcking preparation
#Researcher: Kholoud Tafesh
#UKABCS Team1 LmjF Project

#-------------------------------#

library(dplyr)
library(stringr)

# 1. load data:

structures_data = read.csv("F:/UKABCS_Team1/phase3_Lmajor/1.data/output/final/LmjF_final_structure_quality_assessment_table.csv")
pockets_data = read.csv("F:/UKABCS_Team1/phase3_Lmajor/1.data/output/final/lmjF_Final_Pocket_Assessment.csv")

# 2. clean data for mergging:

# remove "out":

pockets_data_clean = pockets_data %>%
  mutate(Protein = str_replace(Protein, "_out$", ""))

# 3. merge data based on common identifier: "Protein"

merged_data = inner_join(structures_data,
                         pockets_data_clean, by = "Protein")

# 4.apply filtration (Target Prioritization):

final_prioritized_targets = merged_data %>%
  filter(
    Mean_pLDDT > 70,       # exclude low-quality structures
    Druggability > 0.8     # select pockets with high drug-ability
  ) %>%
  
  #Order targets in descending order by drug-ability, then by structure quality
  arrange(desc(Druggability),
          desc(Mean_pLDDT))

# 5. Reviewing Results & Ensuring Biodiversity:

#Print the number of final targets to ensure they fall within the target range (15-25 targets):

cat("Total targets after filtering:",
    nrow(final_prioritized_targets), "\n") # 10

print(head(final_prioritized_targets))

# 6. save final result:
write.csv(final_prioritized_targets,
          file = "F:/UKABCS_Team1/phase3_Lmajor/1.data/output/final/Phase3_Final_LmjF_Filtered_Targets.csv",
          row.names = FALSE)
