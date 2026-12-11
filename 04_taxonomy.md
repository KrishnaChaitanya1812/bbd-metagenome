BBD Metagenome: Taxonomy
================
Krishna Chaitanya Arugonda
2026-12-09

<!--
Explain what this step does and why, and copy each command you ran into a
bash chunk. R chunks run from the top of the repository.
-->

Taxonomic classification of the most complete bins with GTDB-Tk.
Commands for this step were run in `gtdbtk/`.

## Taxonomic classification using GTDB-Tk

GTDB-Tk was used to determine the taxonomic identities of the 14
selected genome bins recovered from the black band disease (BBD)
metagenome.

GTDB-Tk classifies microbial genomes using conserved marker genes,
phylogenetic placement and average nucleotide identity against reference
genomes in the Genome Taxonomy Database (GTDB).

Taxonomic classification provides insight into the microbial community
associated with black band disease and supports the interpretation of
downstream functional and metabolic pathway analyses.

### Running GTDB-Tk

``` bash
cd ~/bbd-metagenome/gtdbtk

cat run_gtdbtk.sh

sbatch run_gtdbtk.sh

squeue -u "$USER"
```

### Verification of job completion

``` bash
sacct -j 784 --format=JobID,JobName,State,Elapsed,ExitCode
```

The GTDB-Tk job completed successfully with an exit code of 0:0 and a
total runtime of 39 minutes and 33 seconds.

### Retrieving taxonomic classifications

``` bash
cd ~/bbd-metagenome

cut -f1,2 gtdbtk/out/gtdbtk.bac120.summary.tsv
```

## Taxonomic classification results

``` r
taxonomy <- read.delim(
  "gtdbtk/out/gtdbtk.bac120.summary.tsv",
  sep = "\t",
  header = TRUE
)

knitr::kable(
  taxonomy[, c("user_genome", "classification")],
  col.names = c("Genome bin", "GTDB-Tk classification"),
  caption = "Taxonomic classification of selected BBD genome bins."
)
```

| Genome bin | GTDB-Tk classification |
|:---|:---|
| contig_328 | d\_\_Bacteria;p\_\_Bacteroidota;c\_\_Bacteroidia;o\_\_Cytophagales;f\_\_Bernardetiaceae;g\_\_UBA2561;s\_\_UBA2561 sp002340355 |
| metabat.10 | Unclassified Bacteria |
| metabat.16 | d\_\_Bacteria;p\_\_Campylobacterota;c\_\_Campylobacteria;o\_\_Campylobacterales;f\_\_Arcobacteraceae;g**Poseidonibacter;s** |
| metabat.26 | d\_\_Bacteria;p\_\_Cyanobacteria;c\_\_Cyanobacteriia;o\_\_Cyanobacteriales;f\_\_Desertifilaceae;g\_\_Roseofilum;s\_\_Roseofilum reptotaenium_A |
| metabat.28 | d\_\_Bacteria;p\_\_Desulfobacterota;c\_\_Desulfobacteria;o\_\_Desulfobacterales;f\_\_Desulforegulaceae;g**;s** |
| metabat.29 | d\_\_Bacteria;p\_\_Desulfobacterota;c\_\_Desulfobacteria;o\_\_Desulfobacterales;f\_\_Desulforegulaceae;g**;s** |
| metabat.3 | d\_\_Bacteria;p\_\_Firmicutes_A;c\_\_Clostridia;o\_\_Lachnospirales;f\_\_Vallitaleaceae;g**;s** |
| metabat.35 | d\_\_Bacteria;p\_\_Bacteroidota;c\_\_Bacteroidia;o\_\_Flavobacteriales;f\_\_Flavobacteriaceae;g**Winogradskyella;s** |
| metabat.38 | d\_\_Bacteria;p\_\_Campylobacterota;c\_\_Campylobacteria;o\_\_Campylobacterales;f\_\_Arcobacteraceae;g**Halarcobacter;s** |
| metabat.40 | d\_\_Bacteria;p\_\_Campylobacterota;c\_\_Campylobacteria;o\_\_Campylobacterales;f\_\_Arcobacteraceae;g**Halarcobacter;s** |
| metabat.47 | d\_\_Bacteria;p\_\_Firmicutes_A;c\_\_Clostridia;o\_\_Lachnospirales;f\_\_Vallitaleaceae;g**;s** |
| metabat.5 | d\_\_Bacteria;p\_\_Bacteroidota;c\_\_Bacteroidia;o\_\_Flavobacteriales;f\_\_Flavobacteriaceae;g**DT-34;s** |
| metabat.51 | d\_\_Bacteria;p\_\_Desulfobacterota_I;c\_\_Desulfovibrionia;o\_\_Desulfovibrionales;f\_\_Desulfovibrionaceae;g**Maridesulfovibrio;s** |
| metabat.62 | d\_\_Bacteria;p\_\_Campylobacterota;c\_\_Campylobacteria;o\_\_Campylobacterales;f\_\_Sulfurospirillaceae;g**Sulfurospirillum_A;s** |

Taxonomic classification of selected BBD genome bins.

### Distribution of genome bins across bacterial phyla

``` r
classification <- taxonomy$classification

phylum <- ifelse(
  grepl("p__", classification),
  sub(".*p__([^;]+).*", "\\1", classification),
  "Unclassified"
)

phylum_counts <- sort(table(phylum))

barplot(
  phylum_counts,
  horiz = TRUE,
  las = 1,
  col = "steelblue",
  xlab = "Number of genome bins",
  main = "Taxonomic composition of selected BBD genome bins",
  xlim = c(0, max(phylum_counts) + 1)
)
```

![](04_taxonomy_files/figure-gfm/taxonomy-plot-1.png)<!-- -->

## Interpretation

Of the 14 selected genome bins, 13 were assigned to bacterial phyla,
while metabat.10 remained unclassified beyond the bacterial domain.

Campylobacterota was the most frequently represented phylum among the
selected bins, followed by Bacteroidota.

The cyanobacterial genome bin metabat.26 was classified as Roseofilum
reptotaenium_A. This finding is particularly relevant because
filamentous cyanobacteria belonging to Roseofilum are associated with
black band disease in corals.

The identification of members of Desulfobacterota and Desulfobacterota_I
suggests the potential presence of microorganisms involved in sulfur
cycling, including sulfate reduction. Such processes are relevant to the
development of sulfide-rich microenvironments associated with black band
disease.

The recovery of Campylobacterota, including Halarcobacter and
Sulfurospirillum_A, further highlights the potential importance of
sulfur-associated microbial processes within the disease-associated
community.

However, taxonomic identity alone does not confirm metabolic activity.
Furthermore, the low completeness of several genome bins limits the
reliability of fine-scale taxonomic and functional interpretations.
These findings should therefore be evaluated alongside gene annotation
and metabolic pathway reconstruction results.
