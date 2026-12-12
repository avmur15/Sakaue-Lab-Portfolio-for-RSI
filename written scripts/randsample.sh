# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Downsamples pseudobulks to 250,000,000 fragments if over before MACS2 analysis

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N randsample
#$ -l mfree=10G,h_rt=01:00:00
#$ -t 1-203:1
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_downsample/randsample.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_downsample/randsample.err
#$ -M avnimurarka@outlook.com
#$ -m a

HOME="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_downsample"
BED_FILE=$(sed -n "${SGE_TASK_ID}p" "$HOME/pseudobulked_fragfiles_list.txt")
BED_NAME=$(basename "$BED_FILE" .bed)

source /net/sakaue/vol1/home/avnim3/miniconda3/etc/profile.d/conda.sh
conda activate macs2

macs2 randsample \
  -i "${BED_FILE}" \
  -n 250000000 \
  --seed 12345 \
  -f BEDPE \
  --outdir "$HOME" \
  -o "${BED_NAME}_down.bed"