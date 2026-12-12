# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Activates the conda environment and runs the umap.R script to create UMAPs of the data

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N umap
#$ -l mfree=5G,h_rt=00:05:00
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/UMAP/logs/umap.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/UMAP/logs/umap.err
#$ -M avnimurarka@outlook.com
#$ -m ea

HOME="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni"
SCRIPT="$HOME/UMAP/scripts/umap.R"

source /net/sakaue/vol1/home/avnim3/miniconda3/etc/profile.d/conda.sh
conda activate r_multiome

Rscript ${SCRIPT}