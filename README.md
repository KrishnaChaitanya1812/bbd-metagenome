# Black Band Disease – Metagenomic Analysis

**MB5370 – Techniques in Marine Science 1**  
James Cook University | 2026  
Krishna Chaitanya Arugonda

## Overview

This project explores the microbial community associated with Black Band Disease (BBD) in the coral *Acropora hyacinthus* using Nanopore metagenomic sequencing data.

The project was undertaken as part of Workshop 4 of the Marine Genomics module. It introduced me to the different stages of metagenomic analysis, from genome assembly to the identification of potential metabolic pathways.

## Analysis Workflow

| Stage | Tool | Analysis |
|---|---|---|
| 1 | Flye | Genome assembly |
| 2 | MetaBAT2 | Metagenomic binning |
| 3 | CheckM | Genome completeness and contamination |
| 4 | GTDB-Tk | Taxonomic classification |
| 5 | Prokka | Gene annotation |
| 6 | MinPath | Metabolic pathway reconstruction |

## Repository Contents

- [Genome assembly](01_assembly.Rmd)
- [Metagenomic binning](02_binning.Rmd)
- [Genome quality assessment](03_bin_quality.Rmd)
- [Taxonomic classification](04_taxonomy.Rmd)
- [Gene annotation](05_gene_annotation.Rmd)
- [Metabolic pathways](06_metabolic_pathways.Rmd)

## Published Report

[View the Black Band Disease analysis report](https://krishnachaitanya1812.github.io/MarineGenomics/)

## Related Repositories

- [Marine Genomics overview](https://github.com/KrishnaChaitanya1812/MarineGenomics)
- [Marine Genomics Workshops 1–3](https://github.com/KrishnaChaitanya1812/mb5370-workshops)

## Skills Developed

Through this project, I gained practical experience in:

- Linux and command-line bioinformatics
- Metagenomic sequence analysis
- Genome assembly and binning
- Genome quality assessment
- Microbial taxonomy and functional annotation
- Scientific reporting using R Markdown

## Limitations

Genome completeness, contamination and database coverage can influence the interpretation of metagenomic results. Predicted metabolic pathways indicate potential microbial functions rather than directly measured metabolic activity.

## Acknowledgements

The original repository structure, datasets and analytical workflow were provided through the MB5370 Marine Genomics module at James Cook University.

This repository documents my work using these teaching resources.
