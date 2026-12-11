BBD Metagenome: Gene Annotation
================
Krishna Chaitanya Arugonda
2026-12-09

<!--
Explain what this step does and why, and copy each command you ran into a
bash chunk. R chunks run from the top of the repository.
-->

Gene prediction and annotation of the most complete bins with Prokka.
Commands for this step were run in `prokka/`.

## Functional gene annotation using Prokka

Prokka was used to identify genes within the selected metagenome bins
and predict their potential functions based on sequence similarity to
previously characterised genes. Functional annotation provides the
foundation for investigating metabolic processes within the Black Band
Disease microbial community.

### Annotation of an individual bin

``` bash
cd ~/bbd-metagenome/prokka

cat ../checkm/bbd_topbins.txt

bin=metabat.5

prokka --cpus 2 --outdir $bin --prefix $bin ../metabat/bins_bbd/${bin}.fa

ls metabat.5

head metabat.5/metabat.5.tsv
```

### Annotation of all selected bins

A SLURM job was submitted to perform functional annotation across the
selected metagenome bins.

``` bash
sbatch run_prokka.sh

squeue -u "$USER"
```

## Verification of gene annotation outputs

The Prokka annotation job completed successfully, generating annotation
files for all 14 selected genome bins.

``` bash
cd ~/bbd-metagenome

sacct -j 785 --format=JobID,JobName,State,Elapsed,ExitCode

find prokka -name "*.tsv" | sort

find prokka -name "*.tsv" | wc -l

for file in prokka/*/*.txt; do
    echo "===== $(basename "$file" .txt) ====="
    cat "$file"
    echo
done
```

## Gene annotation results

Prokka summary files were used to compare recovered genome sizes, coding
sequences (CDS), ribosomal RNA (rRNA), transfer RNA (tRNA),
transfer-messenger RNA (tmRNA) and CRISPR arrays among the selected
genome bins.

``` r
bins <- scan(
  "checkm/bbd_topbins.txt",
  what = character(),
  quiet = TRUE
)

summary_files <- file.path(
  "prokka", bins, paste0(bins, ".txt")
)

stopifnot(all(file.exists(summary_files)))

annotation <- do.call(rbind, lapply(summary_files, function(file) {

  lines <- readLines(file)

  get_value <- function(key, default = 0) {
    result <- grep(
      paste0("^", key, ":"),
      lines,
      value = TRUE
    )

    if (length(result) == 0) return(default)

    as.numeric(trimws(sub("^[^:]+:", "", result[1])))
  }

  data.frame(
    Bin = sub("\\.txt$", "", basename(file)),
    Contigs = get_value("contigs", NA_real_),
    Bases = get_value("bases", NA_real_),
    CDS = get_value("CDS", NA_real_),
    rRNA = get_value("rRNA"),
    tRNA = get_value("tRNA"),
    tmRNA = get_value("tmRNA"),
    CRISPR = get_value("CRISPR")
  )
}))

annotation <- annotation[
  order(annotation$CDS, decreasing = TRUE),
]

rownames(annotation) <- NULL

knitr::kable(
  annotation,
  row.names = FALSE,
  caption = "Summary of Prokka gene annotations across selected genome bins."
)
```

| Bin        | Contigs |   Bases |  CDS | rRNA | tRNA | tmRNA | CRISPR |
|:-----------|--------:|--------:|-----:|-----:|-----:|------:|-------:|
| metabat.26 |       5 | 5826598 | 5506 |    4 |   47 |     1 |      6 |
| contig_328 |       1 | 4706702 | 3913 |    4 |   46 |     1 |      3 |
| metabat.5  |     247 | 2040079 | 2028 |    0 |   23 |     0 |      1 |
| metabat.35 |     101 | 1138073 | 1072 |    1 |   31 |     0 |      0 |
| metabat.10 |     102 |  675275 |  908 |    0 |   19 |     0 |      0 |
| metabat.29 |       7 |  796821 |  774 |    0 |   11 |     1 |      3 |
| metabat.28 |       9 |  778570 |  773 |    0 |    6 |     0 |      1 |
| metabat.38 |      10 |  794854 |  754 |    2 |    4 |     1 |      1 |
| metabat.62 |      67 |  428968 |  683 |    0 |    2 |     0 |      0 |
| metabat.16 |      58 |  453636 |  613 |    0 |    0 |     0 |      0 |
| metabat.40 |       5 |  458349 |  449 |    3 |   23 |     0 |      0 |
| metabat.51 |      12 |  390829 |  385 |    0 |   16 |     0 |      0 |
| metabat.3  |       9 |  380709 |  371 |    0 |    2 |     1 |      1 |
| metabat.47 |      13 |  248614 |  249 |    0 |    1 |     0 |      0 |

Summary of Prokka gene annotations across selected genome bins.

## Comparison of protein-coding sequences

``` r
plot_data <- annotation[order(annotation$CDS), ]

barplot(
  plot_data$CDS,
  names.arg = plot_data$Bin,
  horiz = TRUE,
  las = 1,
  col = "steelblue",
  xlab = "Number of coding sequences (CDS)",
  main = "Coding sequences across BBD genome bins",
  cex.names = 0.8
)
```

![](05_gene_annotation_files/figure-gfm/cds-comparison-1.png)<!-- -->

## Relationship between genome size and coding sequences

``` r
plot(
  annotation$Bases / 1000000,
  annotation$CDS,
  pch = 19,
  col = "steelblue",
  xlab = "Recovered genome size (Mb)",
  ylab = "Number of coding sequences",
  main = "Genome size and predicted coding sequences"
)

selected <- annotation$Bin %in% c(
  "contig_328", "metabat.26"
)

text(
  annotation$Bases[selected] / 1000000,
  annotation$CDS[selected],
  labels = annotation$Bin[selected],
  pos = 2,
  cex = 0.8
)
```

![](05_gene_annotation_files/figure-gfm/genome-size-cds-1.png)<!-- -->

## Interpretation

Functional gene annotation revealed substantial variation in the number
of predicted coding sequences and other genomic features among the
selected genome bins.

The cyanobacterial bin metabat.26, classified as *Roseofilum
reptotaenium_A*, contained 5,506 predicted coding sequences across
approximately 5.83 Mb of recovered genomic sequence. This bin also
contained four rRNA genes, 47 tRNA genes, one tmRNA gene and six CRISPR
arrays.

Similarly, contig_328 contained 3,913 predicted coding sequences across
approximately 4.71 Mb of genomic sequence.

In contrast, smaller genome bins such as metabat.47 contained
substantially fewer predicted coding sequences.

Differences in gene counts may reflect variation in genome size,
completeness, fragmentation and biological characteristics among
microbial taxa. Consequently, lower gene counts should not automatically
be interpreted as evidence of reduced metabolic diversity.

The identification of coding sequences and associated functional
annotations provides the foundation for subsequent metabolic pathway
reconstruction using MinPath.

However, predicted gene functions represent potential biological
capabilities rather than direct evidence of gene expression or metabolic
activity within the black band disease microbial community.

## Reference

Seemann, T. (2014). Prokka: Rapid prokaryotic genome annotation.
*Bioinformatics, 30*(14), 2068–2069.
<https://doi.org/10.1093/bioinformatics/btu153>
