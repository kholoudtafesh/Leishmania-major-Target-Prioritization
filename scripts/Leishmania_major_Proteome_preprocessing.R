#QC-R: Lmajor_proteome Preprocessing
#Kholoud Tafesh
#install.packages("BiocManager")
#BiocManager::install("Biostrings")

library(Biostrings)
library(ggplot2)


# read protein.fasta
L_major_proteome = readAAStringSet("F:/UKABCS_Team1/Phase1/data/raw/leishmania_major/1.Raw_data/Proteome/leishmania_major_proteome_raw.fasta")

# calc protein length:

protein_length = width(L_major_proteome)
protein_length

length_df = data.frame(Length = protein_length)
length_df

#3. Protein length dist:

hist(protein_length)

###

hist(protein_length,
     breaks = 50,
     main = "L.Major Protein Length Distribution",
     xlab = "Protein Length (aa)")

#output: highly skewed to right;The vast majority of proteins are short and cluster in the left part of the graph, but there are some "outliers" of rare and very long proteins that reach more than 10,000 amino acids. 

####################

ggplot(length_df, aes(x=Length)) + 
  geom_histogram(binwidth=50, fill="steelblue", color="black") +
  theme_minimal() +
  labs(title="L. major Protein Length Distribution", x="Length (AA)", y="Frequency") +
  xlim(0, 2000)

#output: The most frequent lengths fall approximately between 300 to 400 amino acids, then the frequency starts to decrease gradually as the protein length increases.

###############################

pro_len_summary = summary(protein_length)
pro_len_summary

# Detection of anomalies (Truncated proteins): to Exclusion very short proteins

clean_proteome = L_major_proteome[width(L_major_proteome) >= 50]
clean_proteome

#to save
writeXStringSet(clean_proteome, "leishmania_major_proteome_clean.fasta")

#or save in specific wd:
writeXStringSet(clean_proteome,
                "F:/UKABCS_Team1/Phase1/data/processed/leishmania_major/Proteome/leishmania_major_proteome_clean.fasta")

###################################
#check QC again after filtering:

is.na(clean_proteome)

View(as.data.frame(clean_proteome[1:50]))

as.character(clean_proteome[5])

#check duplication:
seq_char = as.character(clean_proteome)

duplicated_idx = duplicated(seq_char)

duplicate_df = data.frame(
  Protein_ID = names(clean_proteome)[duplicated_idx],
  Sequence = seq_char[duplicated_idx]
)

cat("Duplicate sequences:",
    nrow(duplicate_df), "\n")

write.csv(duplicate_df,
          "leishmania_major_duplicate_sequences.csv",
          row.names = FALSE)


# Removing duplicate sequences:

unique_idx = !duplicated(seq_char)

proteins_nr = clean_proteome[unique_idx]
proteins_nr

cat("Original sequences:", length(clean_proteome), "\n")
cat("Non-redundant sequences:", length(proteins_nr), "\n")

# Save non-redundant FASTA
writeXStringSet(
  proteins_nr,
  filepath = "leishmania_major_proteome_nr.fasta"
)

cat("Non-redundant FASTA saved.\n")

#####################
#pheno_table:
 
headers = names(clean_proteome)        

seqs = as.character(clean_proteome)

lengths = width(clean_proteome)        

p_id = sub("^([^| ]+).*", "\\1", headers)

g_name = sub(".*gene=([^| ]+).*", "\\1", headers)

p_name = sub(".*gene_product=([^|]+).*", "\\1", headers)

p_name = trimws(p_name)

p_name = gsub(", putative", "", p_name, ignore.case = TRUE)

p_status = ifelse(grepl("putative", p_name, ignore.case = TRUE), 
                          "Putative / Predicted", 
                          "Confirmed Function")


final_table = data.frame(
  protein_id = p_id,
  gene_name = g_name,
  protein_name = p_name,
  protein_length = lengths,
  predicted_function = p_status,
  sequence = seqs,
  row.names = NULL,
  stringsAsFactors = FALSE
)

View(final_table)

write.csv(final_table, "Lmajor_annotated_protein.csv", row.names = FALSE)
