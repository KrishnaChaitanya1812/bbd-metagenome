BBD Metagenome: Metabolic Pathways
================
Krishna Chaitanya Arugonda
2026-12-09

<!--
Explain what this step does and why, and copy each command you ran into a
bash chunk. R chunks run from the top of the repository.
-->

## Introduction

Metabolic pathway reconstruction provides insights into the potential
functional capabilities of microbial communities associated with black
band disease (BBD) in the coral *Acropora hyacinthus*.

## Metabolic pathway reconstruction using MinPath

MinPath (Minimal Pathway) infers metabolic pathways from functional gene
annotations using a parsimony-based approach. Enzyme Commission (EC)
identifiers obtained from gene annotations are used to identify a
minimal set of metabolic pathways that can explain the observed enzyme
functions.

This analysis helps investigate the potential roles of microbial
communities in nutrient cycling, energy metabolism and biogeochemical
processes associated with black band disease.

### Verification of metabolic pathway outputs

``` bash
cd ~/bbd-metagenome

find minpath -name "*.ec.report" | sort

find minpath -name "*.ec.report" | wc -l
```

Metabolic pathway report files were recovered for all 14 selected genome
bins.

The MinPath reports contain pathway identifiers, pathway names, the
number of expected enzyme families, the number of detected enzyme
families and whether each pathway was retained by the MinPath algorithm.

## Metabolic pathway reconstruction results

``` r
report_files <- list.files(
  "minpath",
  pattern = "\\.ec\\.report$",
  full.names = TRUE
)

pathway_data <- do.call(rbind, lapply(report_files, function(file) {

  lines <- readLines(file)

  lines <- grep("^path\\s", lines, value = TRUE)

  data.frame(
    Bin = sub("\\.ec\\.report$", "", basename(file)),
    Pathway_ID = sub("^path\\s+(\\S+).*", "\\1", lines),
    MinPath = as.integer(sub(".*minpath\\s+(\\d+).*", "\\1", lines)),
    Expected = as.integer(sub(".*fam0\\s+(\\d+).*", "\\1", lines)),
    Detected = as.integer(sub(".*fam-found\\s+(\\d+).*", "\\1", lines)),
    Pathway = sub(".*\\sname\\s+", "", lines)
  )
}))

inferred <- subset(pathway_data, MinPath == 1)

inferred$Coverage <- round(
  100 * inferred$Detected / inferred$Expected, 1
)

pathway_counts <- as.data.frame(table(inferred$Bin))

colnames(pathway_counts) <- c("Genome bin", "Inferred pathways")

knitr::kable(
  pathway_counts,
  caption = "Number of metabolic pathways inferred for each genome bin."
)
```

| Genome bin | Inferred pathways |
|:-----------|------------------:|
| contig_328 |               339 |
| metabat.10 |               102 |
| metabat.16 |                43 |
| metabat.26 |               378 |
| metabat.28 |                74 |
| metabat.29 |               132 |
| metabat.3  |                59 |
| metabat.35 |               163 |
| metabat.38 |                80 |
| metabat.40 |               106 |
| metabat.47 |                38 |
| metabat.5  |               221 |
| metabat.51 |                63 |
| metabat.62 |                46 |

Number of metabolic pathways inferred for each genome bin.

### Comparison of metabolic pathways among genome bins

``` r
counts <- sort(table(inferred$Bin))

barplot(
  counts,
  horiz = TRUE,
  las = 1,
  col = "steelblue",
  xlab = "Number of inferred metabolic pathways",
  main = "Metabolic pathways across BBD genome bins",
  cex.names = 0.8
)
```

![](06_metabolic_pathways_files/figure-gfm/pathway-count-plot-1.png)<!-- -->

### Ecologically relevant metabolic pathways

``` r
relevant <- inferred[
  grepl(
    "photosynthesis|Calvin|sulfate reduction|sulfide oxidation|nitrate reduction|carbon fixation|nitrogen fixation",
    inferred$Pathway,
    ignore.case = TRUE
  ),
]

knitr::kable(
  relevant[, c(
    "Bin", "Pathway", "Detected",
    "Expected", "Coverage"
  )],
  caption = "Selected metabolic pathways relevant to black band disease."
)
```

|  | Bin | Pathway | Detected | Expected | Coverage |
|:---|:---|:---|---:|---:|---:|
| 71 | contig_328 | Calvin-Benson-Bassham cycle | 6 | 11 | 54.5 |
| 382 | contig_328 | assimilatory sulfate reduction I | 3 | 4 | 75.0 |
| 414 | contig_328 | sucrose biosynthesis I (from photosynthesis) | 5 | 8 | 62.5 |
| 671 | metabat.10 | nitrate reduction III (dissimilatory) | 1 | 2 | 50.0 |
| 672 | metabat.10 | nitrate reduction IX (dissimilatory) | 1 | 2 | 50.0 |
| 673 | metabat.10 | nitrate reduction VIII (dissimilatory) | 1 | 2 | 50.0 |
| 674 | metabat.10 | nitrate reduction VIIIb (dissimilatory) | 1 | 1 | 100.0 |
| 845 | metabat.16 | nitrate reduction X (dissimilatory, periplasmic) | 1 | 2 | 50.0 |
| 981 | metabat.26 | Calvin-Benson-Bassham cycle | 9 | 11 | 81.8 |
| 1198 | metabat.26 | sulfide oxidation I (to sulfur globules) | 1 | 1 | 100.0 |
| 1210 | metabat.26 | nitrate reduction III (dissimilatory) | 1 | 2 | 50.0 |
| 1211 | metabat.26 | nitrate reduction IX (dissimilatory) | 1 | 2 | 50.0 |
| 1212 | metabat.26 | nitrate reduction VIII (dissimilatory) | 1 | 2 | 50.0 |
| 1213 | metabat.26 | nitrate reduction VIIIb (dissimilatory) | 1 | 1 | 100.0 |
| 1214 | metabat.26 | photosynthesis light reactions | 4 | 4 | 100.0 |
| 1240 | metabat.26 | oxygenic photosynthesis | 13 | 15 | 86.7 |
| 1305 | metabat.26 | assimilatory sulfate reduction I | 3 | 4 | 75.0 |
| 1343 | metabat.26 | sucrose biosynthesis I (from photosynthesis) | 5 | 8 | 62.5 |
| 1839 | metabat.29 | nitrate reduction IX (dissimilatory) | 1 | 2 | 50.0 |
| 1961 | metabat.29 | superpathway of sulfide oxidation (phototrophic sulfur bacteria) | 1 | 7 | 14.3 |
| 2045 | metabat.3 | photosynthesis light reactions | 1 | 4 | 25.0 |
| 2593 | metabat.38 | nitrate reduction IX (dissimilatory) | 1 | 2 | 50.0 |
| 2594 | metabat.38 | nitrate reduction X (dissimilatory, periplasmic) | 2 | 2 | 100.0 |
| 2839 | metabat.40 | sulfide oxidation I (to sulfur globules) | 1 | 1 | 100.0 |
| 2847 | metabat.40 | nitrate reduction X (dissimilatory, periplasmic) | 1 | 2 | 50.0 |
| 3671 | metabat.51 | sucrose biosynthesis I (from photosynthesis) | 4 | 8 | 50.0 |
| 3789 | metabat.62 | nitrate reduction X (dissimilatory, periplasmic) | 1 | 2 | 50.0 |

Selected metabolic pathways relevant to black band disease.

## Interpretation

Metabolic pathway reconstruction revealed potential functional diversity
among the microbial genome bins recovered from the black band disease
metagenome.

The cyanobacterial bin metabat.26, classified as Roseofilum
reptotaenium_A, exhibited strong genomic evidence for photosynthetic
metabolism. All four enzyme families associated with photosynthetic
light reactions were detected, together with 13 of 15 enzyme families
associated with oxygenic photosynthesis.

Additionally, nine of the eleven enzyme families associated with the
Calvin-Benson-Bassham cycle were recovered, suggesting potential for
inorganic carbon fixation.

The detection of enzyme families associated with sulfide oxidation,
assimilatory sulfate reduction and nitrate reduction suggests potential
involvement in sulfur and nitrogen metabolism.

These metabolic processes are ecologically relevant to black band
disease because microbial interactions can contribute to the development
of oxygen and sulfide gradients within the microbial mat.

However, inferred pathways represent potential metabolic capabilities
rather than confirmed physiological activity. Assimilatory sulfate
reduction should not be interpreted as evidence of dissimilatory sulfate
reduction or sulfide production.

Furthermore, incomplete genome recovery and shared enzyme functions may
influence pathway reconstruction. Consequently, the absence of an
inferred pathway does not necessarily indicate the absence of that
metabolic capability.
