BBD Metagenome: Binning
================
Krishna Chaitanya Arugonda
2026-12-09

<!--
Explain what this step does and why, and copy each command you ran into a
bash chunk. R chunks run from the top of the repository.
-->

Binning of the assembled contigs into genomes with MetaBAT 2. Commands
for this step were run in `metabat/`.

## Metagenomic binning using MetaBAT 2

Metagenomic binning groups assembled contigs into putative microbial
genomes based on sequence composition and sequencing coverage. MetaBAT 2
was used in the supplied workflow to recover microbial genome bins from
the black band disease metagenome.

### Prepared binning results

Due to computational time constraints, the precomputed binning results
supplied with the workshop were used for subsequent analyses.

The available bins were inspected using the following commands:

``` bash
cd ~/bbd-metagenome

ls -lh metabat/bins_bbd/ | head

find -L metabat/bins_bbd -maxdepth 1 -name "*.fa" | wc -l

ls -lh /pvol/data/mg/bbd/metabat/
```

### Binning results

| Metric                                |  Value |
|---------------------------------------|-------:|
| Total assembled contigs               |  7,961 |
| Available genome bin FASTA files      |     75 |
| Ordered assembly file size            |  66 MB |
| Sequencing depth file size            | 112 KB |
| Bins selected for downstream analysis |     14 |

### Interpretation

The supplied binning directory contained 75 genome FASTA files,
representing candidate microbial genomes or genome fragments recovered
from the black band disease metagenome.

Fourteen bins were selected for subsequent taxonomic classification,
gene annotation and metabolic pathway analysis.

However, the recovery of a genome bin does not necessarily indicate that
a complete microbial genome has been reconstructed. Completeness and
contamination were therefore evaluated using CheckM.
