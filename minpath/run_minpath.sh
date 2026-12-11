#!/bin/bash
#SBATCH --time=60
#SBATCH --ntasks=1 --mem=2gb
echo "Starting minpath in $(pwd) at $(date)"
shopt -s expand_aliases
alias minpath='apptainer run -B /pvol:/pvol /pvol/data/sif/minpath.sif python3 /usr/local/MinPath/MinPath.py'
while read bin;do
  cat ../prokka/$bin/${bin}.tsv | awk -F '\t' '$5{printf("%s\t%s\n", $1,$5)}' | grep -v '^locus' > ${bin}.ec
  minpath -ec ${bin}.ec -report ${bin}.ec.report -details ${bin}.ec.details
done < ../checkm/bbd_topbins.txt
echo "Finished minpath in $(pwd) at $(date)"
