BBD Metagenome: Assembly
================
Krishna Chaitanya Arugonda
2026-12-09

<!--
Explain what this step does and why, and copy each command you ran into a
bash chunk. R chunks run from the top of the repository.
-->

Assembly of the BBD nanopore reads with Flye. Commands for this step
were run in `flye/`.

## Introduction

Black Band Disease (BBD) is a coral disease associated with a complex
microbial community. Metagenomic sequencing allows the genetic
composition and functional potential of this community to be
investigated.

## Metagenome assembly using Flye

Flye is a long-read assembler used to reconstruct contiguous DNA
sequences from overlapping sequencing reads. Metagenome assembly
provides the foundation for subsequent genome binning, quality
assessment, taxonomic classification and functional annotation.

### Prepared metagenome assembly

Due to computational time constraints, the precomputed Flye assembly
provided in the workshop was used for subsequent analyses. The assembly
was accessed through a symbolic link to the shared dataset.

``` bash
cd ~/bbd-metagenome/flye
ln -s /pvol/data/mg/bbd/flye/bbd .
```

### Assembly statistics

### Original assembly parameters

The supplied metagenome assembly was generated using Flye with the
following command:

``` bash
flye --nano-hq ../raw_data/bbd_0.1.fastq.gz --threads 12 --out-dir bbd --meta
```

The `--meta` option enables metagenomic assembly, accounting for
differences in sequencing coverage among organisms within a microbial
community. The original assembly used 12 computational threads.

### Assembly results

| Assembly metric            |      Value |
|----------------------------|-----------:|
| Total assembly length (bp) | 67,202,898 |
| Number of contigs          |      7,961 |
| Average contig length (bp) |   8,441.51 |
| Largest contig (bp)        |  4,706,702 |
| N50 (bp)                   |     13,163 |
| N60 (bp)                   |      9,207 |
| N70 (bp)                   |      6,814 |
| N80 (bp)                   |      4,853 |
| N90 (bp)                   |      3,062 |
| Smallest contig (bp)       |        217 |
| Ambiguous bases            |          0 |
| Gaps                       |          0 |

### Interpretation

The supplied Flye metagenome assembly consisted of 7,961 contigs with a
total length of approximately 67.20 Mb. The largest contig was
approximately 4.71 Mb, while the N50 was 13,163 bp.

The large number of contigs and relatively low N50 indicate substantial
fragmentation, which may reflect differences in microbial abundance,
sequencing coverage and genomic complexity within the black band disease
microbial community.

The assembly contained no ambiguous bases or reported gaps. However,
these metrics alone do not establish genome completeness or accuracy.
Genome binning and subsequent quality assessment are required to
reconstruct and evaluate individual microbial genomes.
