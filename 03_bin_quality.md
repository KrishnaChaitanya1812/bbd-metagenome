BBD Metagenome: Bin Quality
================
Krishna Chaitanya Arugonda
2026-12-09

<!--
Explain what this step does and why, and copy each command you ran into a
bash chunk. R chunks run from the top of the repository.
-->

Completeness and contamination of each bin, estimated with CheckM, and
selection of the most complete bins for further analysis. Commands for
this step were run in `checkm/`.

## Genome bin quality assessment using CheckM

CheckM estimates the completeness and contamination of microbial genome
bins using lineage-specific marker genes. Completeness indicates the
proportion of expected marker genes recovered, while contamination
estimates the presence of additional copies of marker genes.

### Inspection of prepared CheckM results

The precomputed CheckM results supplied with the workshop were inspected
using the following commands:

``` bash
cd ~/bbd-metagenome

head -n 20 checkm/checkm_results_bbd.txt

cat checkm/bbd_topbins.txt

wc -l checkm/bbd_topbins.txt
```

### Quality assessment of selected bins

| Bin ID     | Completeness (%) | Contamination (%) |
|------------|-----------------:|------------------:|
| contig_328 |            97.62 |              1.64 |
| metabat.26 |            97.56 |              0.67 |
| metabat.5  |            54.72 |              1.60 |
| metabat.35 |            30.47 |              0.52 |
| metabat.38 |            29.31 |              0.00 |
| metabat.47 |            28.95 |              1.75 |
| metabat.29 |            28.82 |              0.00 |
| metabat.40 |            23.98 |              0.00 |
| metabat.28 |            23.21 |              0.00 |
| metabat.16 |            21.55 |              0.00 |
| metabat.51 |            18.40 |              0.00 |
| metabat.3  |            16.55 |              0.00 |
| metabat.62 |            16.54 |              0.00 |
| metabat.10 |            15.52 |              0.00 |

### Interpretation

Of the 14 selected bins, contig_328 and metabat.26 demonstrated the
highest estimated completeness, exceeding 97%, with contamination below
2%.

The bin metabat.5 demonstrated moderate completeness of 54.72%, while
the remaining 11 bins exhibited completeness below 50%.

Although contamination was consistently low among the selected bins, the
low completeness of most bins indicates that substantial portions of
their genomes were not recovered.

Consequently, downstream functional and metabolic pathway analyses
should be interpreted cautiously, particularly when assessing the
absence of specific genes or metabolic pathways in incomplete genomes.
