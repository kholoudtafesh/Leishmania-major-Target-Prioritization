# Archive audit notes

## Archive examined

- File: `Leishmania_Major_Project_Archive_IJPDDR_2026.zip`
- ZIP integrity test: passed.
- Archive entries: 214 files.
- Total uncompressed size: 42,024,039 bytes (approximately 42.0 MB).
- Top-level directories: `01_Data`, `02_Scripts`, `03_Docking_Outputs`, and `04_Supplementary_Tables`.

## Data inventory

### Master protein table

`01_Data/Leish_MajorF_cleaned_master_parasite.csv` contains 6,457 rows and 34 columns. The archived table has:

- 6,266 non-missing `ortholog_count` values.
- 6,266 non-missing `Final_Score` values.
- 191 records without the ortholog-count input and therefore without a final score.
- 6,266 rows for which the stored `Final_Score` equals the sum of the five stored component columns.

The table's component definitions need to be interpreted together with Supplementary Table S7 and the score-generation code.

### Scoring interpretation

The score-generation code calculates:

- `Score_Pathway`: pathway keyword score plus one point when an InterPro identifier is present.
- `Score_Annotation`: one point each for KEGG, GO-function, and InterPro annotations.

InterPro presence therefore contributes to both components. The score is reproducible from the archived component values, but this overlap should be disclosed rather than describing the components as independent evidence.

The essentiality component is calculated from `ortholog_count > 70`. This is an orthology-based proxy, not a genetic essentiality experiment.

### Candidate and score-band export

`Supplementary_Table_S4_Final_Score_Bands.csv` contains 865 rows:

- 40 rows labelled `Top 40 Target`.
- 12 rows labelled `Candidate (Top 52)`.
- 813 rows labelled `Unshortlisted (Score Band 9-12)`.

The separate 52-row candidate export and separate 40-row target CSV are not present in this ZIP. The S4 table does contain the 40 + 12 tier labels, but it is not a substitute for the absent full candidate export.

### Rank-stability table

`Supplementary_Table_S5_Rank_Stability.csv` reports the following Spearman correlations:

| Weighting scenario | Spearman correlation |
|---|---:|
| Equal weights | 1.0000 |
| Expression-heavy | 0.9618 |
| Conservation-focus | 0.9850 |
| Essentiality-focus | 0.9826 |
| Annotation-heavy | 0.9814 |

The expression-heavy scenario is below 0.979. This conflicts with the Zenodo description's summary that the rank order has Spearman rho >= 0.979 across the tested reweightings. The table and the broader summary should be reconciled before reusing that statement.

### Docking results

`01_Data/Docking_Ranked_Results.csv` contains 77 rows, all marked `SUCCESS`. The archived values are:

- Best score: −10.390 kcal/mol (`drug_1151`).
- Least favourable score in the table: −4.604 kcal/mol.
- Median score: −7.18 kcal/mol.
- Next ranked compounds include `drug_516` (−9.789) and `drug_210` (−9.271 kcal/mol).

The docking notebook and Supplementary Table S1 identify AutoDock Vina v1.2.5. The full docking loop uses exhaustiveness 8 and CPU 4; the earlier single-ligand test cell uses exhaustiveness 4. The post-docking README reports a 74.40-minute run duration. Although the ranked-results column is named `Time_min`, the notebook stores raw `elapsed` seconds in that field. Its values sum to 4,443.51 seconds (74.06 minutes), close to the documented 74.40-minute duration. The column name therefore does not match the stored unit.

### Ligand-filtration order

Supplementary Table S8 and the ligand-preparation notes document this execution sequence:

1. Raw inventory: 1,514 compounds.
2. Duplicate removal: 1,236.
3. Drug-likeness: 1,045.
4. PAINS: 990.
5. Brenk: 582.
6. Pharmacophore screening: 166.
7. ADMET-AI screening: 77.
8. Target-compatibility assessment: 77.

The pharmacophore stage is labelled Step 7 and was executed before the ADMET stage labelled Step 6. Do not reorder these stages based only on their step numbers.

The preparation note itself describes the pharmacophore screen as a coarse functional-group/size pre-filter and records open items around the ligand-preparation run and the interpretation of ADMET flags. These limitations should accompany any reuse of the funnel.

## Documentation conflicts and format notes

- `02_Scripts/README_Docking_prep_step.md` contains an earlier status note saying docking had not yet been performed. The archive includes the later docking notebook, 77 successful docking rows, and docking output files. Treat the “docking not yet performed” note as an earlier workflow state, not as the final project status.
- `02_Scripts/lmjF_Docking_Post-docking_README.md` makes compound identity and drug-repurposing statements. The archive includes ligand IDs, SMILES, docking results, and SwissADME output, but those files alone do not independently establish the named drug identities or anti-leishmanial activity. Do not present docking as validation of those claims.
- `04_Supplementary_Tables/Supplementary_Table_S6_Human_BLASTP.csv` is tab-delimited content with no conventional CSV header row, despite its filename extension. Import it as tab-delimited text after confirming the column layout.
- `04_Supplementary_Tables/Supplementary_Table_S1_Software_Versions.csv` records TriTrypDB Release 64. Use that archived version record when describing this package unless a separate source establishes a different release for a specific analysis.

## Files not included in the ZIP

The Phase 3 workflow note describes 22 structures, while `LmjF_Structure_Quality_Assessment_table.csv` contains 38 rows and `LmjF_Top_Pocket_Protein_Assessment.csv` contains 22 rows. These tables describe different output sets and should not be conflated.

The ZIP does not include a separate full 52-row candidate CSV or a separate 40-row target CSV. It also does not include the original raw proteome FASTA, the original transcriptomic input files, or the original AlphaFold PDB/JSON structure files for all assessed proteins. Some derived structural and docking files are present, including selected protein–ligand complexes and docking poses.

Absence from this ZIP does not establish that a file never existed elsewhere in the project. It means only that it was not present in the archive inspected here.

## Source-preservation policy

These notes describe what is present in the archive and identify conflicts that affect reproducibility. They do not modify the source CSVs, scripts, notebooks, or original workflow notes.
