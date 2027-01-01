# UKABCS Team 1 - Phase 3 | Structural Prediction and Druggability Assessment

**Organism:** *Leishmania major* (LmjF)  
**Author:** Kholoud Tafesh  
**Date:** June 14, 2026 (Updated: August 26, 2026)

## Overview
This repository contains the scripts, inputs, and outputs for Phase 3 of the UKABCS Team 1 project. The pipeline encompasses structural prediction of top protein targets using AlphaFold (via ColabFold) and subsequent druggability assessment of the resulting 3D structures using `fpocket`.

## Pipeline Steps

### Step 1: Target Sequence Extraction
- Extracts protein sequences for the top targets from the valid targets FASTA file.
- Cleans FASTA headers to retain only the protein IDs.
- **Outputs:** `Leish_Major_Top_Targets.fasta`

### Step 2: Structural Prediction (AlphaFold)
- Protein structures were predicted using the ColabFold implementation of AlphaFold.
- **Outputs:** `.pdb` and `.json` (scores) files stored in the structural retrieval directory.

### Step 3: Quality Assessment
- Parses AlphaFold output `.json` score files for **22 structures**.
- Computes Mean pLDDT.
- Classifies structure quality based on Mean pLDDT (Excellent: > 90, Good: >= 70, Low/Moderate: < 70).
- **Results Summary:** Out of 22 structures, 8 are classified as "Excellent", 10 as "Good", and 4 as "Low/Moderate".
- **Outputs:** `LmjF_Top_Pocket_Protein_Assessment.csv`

### Step 4: Pocket Detection & Druggability Assessment
- **4.1 Pocket Detection:** Uses `fpocket` via bash script to scan the generated PDB files for potential binding sites.
- **4.2 Result Extraction:** Parses `fpocket` output info files to compile a master dataset of all detected pockets.
- **Pocket Classification:** Scores pockets based on druggability.
    - Filters the best candidate pocket per protein based on the highest Druggability score.
    - **Top Pockets Summary:** 8 Highly druggable, and 14 Druggable pockets among the top targets.
- **Outputs:** - `LmjF_Top_Pocket_Protein_Assessment.csv`
    - `Phase3_LmjF_Metadata.xlsx`

## Dependencies
* **R Packages:** `Biostrings`, `jsonlite`, `dplyr`, `stringr`, `purrr`, `tidyverse`
* **Python Packages:** `pandas`, `openpyxl`, `weasyprint`
* **Tools:** AlphaFold/ColabFold, `fpocket` (installed via bioconda)
