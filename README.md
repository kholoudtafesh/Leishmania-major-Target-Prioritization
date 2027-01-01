# Transparent target prioritization in *Leishmania major*

A computational target-prioritization study and an auditable molecular-docking case study for the platelet-activating factor acetylhydrolase target LmjF.35.3020 (UniProt E9AFC6).

**Project record:** [Zenodo DOI: 10.5281/zenodo.23642605](https://doi.org/10.5281/zenodo.23642605)  
**Complete project archive:** [Leishmania_Major_Project_Archive_IJPDDR_2026.zip](https://zenodo.org/records/23642605/files/Leishmania_Major_Project_Archive_IJPDDR_2026.zip?download=1)

The Zenodo record is the archival source for the complete project package, including the original data files, analysis scripts, supplementary tables, docking outputs and supporting files. This GitHub repository is a companion record and should not be treated as a replacement for the Zenodo archive.

## Study overview

The project developed a computational workflow for prioritizing *L. major* proteins and documenting a structural and docking case study for LmjF.35.3020.

The archived analysis reports:

- A master dataset of **6,457 parasite proteins**.
- Functional annotation coverage of **54.11% InterPro**, **29.72% Gene Ontology**, and **2.85% KEGG**.
- Composite scores available for **6,266 proteins**; the remaining 191 records lack the ortholog-count input used by the essentiality component.
- A 40-protein shortlist nested within a 52-protein candidate export.
- Structural annotation of LmjF.35.3020 as a PAF-AH-family protein, with a predicted Ser266–His390–Asp299 catalytic triad.
- A 77-ligand AutoDock Vina v1.2.5 screen. The archived ranked-results table reports successful docking for all 77 ligands, with predicted best-pose scores from **−10.390 to −4.604 kcal/mol** and a median of **−7.18 kcal/mol**.

These are computational prioritization and pose-ranking results. Docking scores and predicted interactions are not experimental evidence of binding, inhibition, antiparasitic activity, safety, or therapeutic efficacy.

## Repository and archive contents

The complete ZIP archive contains 214 files arranged in four main directories:

| Directory | Contents |
|---|---|
| `01_Data/` | Master protein table, docking-ranked results, structure-quality and pocket-assessment tables, and network tables |
| `02_Scripts/` | R scripts, Jupyter notebooks, and workflow documentation |
| `03_Docking_Outputs/` | Docking poses and logs, selected protein–ligand complexes, PLIP reports, SwissADME outputs, and supporting figures/PDFs |
| `04_Supplementary_Tables/` | Software versions, ligand-screening results, readiness manifest, score bands, rank-stability results, human BLASTP output, score specifications, and ligand-filtration cascade |

This GitHub repository currently mirrors selected workflow documentation, two original R scripts, and selected data/result tables under `data/`, `scripts/`, and `docs/`. It does not contain every binary structure, docking pose, image, PDF, notebook, or full raw dataset from the archive. See [the archive contents](docs/ARCHIVE_CONTENTS.md) and [the archive audit notes](docs/ARCHIVE_AUDIT.md) before reusing individual outputs. The complete files remain available from the Zenodo ZIP linked above.

## Programming Languages and Computational Tools

The project employs a multi-language computational workflow integrating:

- **R** – Proteome data preprocessing, statistical analysis, and data management.
- **Python** – Computational data analysis and workflow execution, including Google Colab-based processing.
- **Bash (Shell scripting)** – Command-line automation and execution of computational workflows in Linux/WSL environments.
- **AutoDock Vina** – Molecular docking and ligand-scoring software.

**Computational environments:** RStudio, Google Colab, and Linux/WSL.

## Reproducibility and interpretation notes

Several details in the archived files require attention when reproducing or interpreting the workflow:

1. The archived score is the sum of five components. InterPro evidence contributes through both `Score_Pathway` and `Score_Annotation`, so InterPro is counted in two components.
2. The `Score_Essentiality` component uses an ortholog-count threshold (>70). It is a computational proxy and must not be interpreted as experimentally demonstrated essentiality.
3. The master table contains 6,457 records, but `Final_Score` is populated for 6,266 records because 191 records lack the ortholog-count input.
4. The archived rank-stability table includes a Spearman correlation of 0.9618 for the expression-heavy weighting scenario. This should be checked against any broader summary that describes all tested scenarios as having correlations of at least 0.979.
5. The ligand-filtration documentation records a non-numeric execution order: pharmacophore screening (Step 7) preceded ADMET screening (Step 6).
6. One older ligand-preparation note states that docking had not yet been run. The archive also contains the later 77-ligand docking results; use the ranked-results table and the versioned docking notebook when examining the completed docking run.
7. `Supplementary_Table_S6_Human_BLASTP.csv` contains tab-delimited records despite its `.csv` extension. Preserve this distinction when importing it.

The audit notes document these points without altering the source data or silently reconciling conflicting records.

## Citation and authorship

Please cite the project using the DOI record:

> *Transparent target prioritization in Leishmania major and a fully auditable AutoDock Vina workflow for the platelet-activating factor acetylhydrolase LmjF.35.3020 (UniProt E9AFC6).* Zenodo. https://doi.org/10.5281/zenodo.23642605

The complete author and contributor metadata should be taken directly from the Zenodo record. This repository does not replace, reorder, or redefine that authorship and contributor record.

The Zenodo archive is distributed under **Creative Commons Attribution 4.0 International (CC BY 4.0)** as stated in its record. Refer to the record for the authoritative rights and attribution details.

## Scope

This repository documents computational target prioritization, structure-based assessment, ligand filtering, docking, and post-docking analyses. The archived results do not establish experimental target validation or therapeutic efficacy.
