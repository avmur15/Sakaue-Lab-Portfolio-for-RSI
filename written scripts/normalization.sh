# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Runs the normalization.R script on Seurat object containing peak x cell matrix and metadata to create a normalized Seurat object

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N normalization
#$ -l mfree=10G,h_rt=01:00:00
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/UMAP/logs/normalization.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/UMAP/logs/normalization.err
#$ -M avnimurarka@outlook.com
#$ -m ea

HOME="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni"
SEURAT="$HOME/filtering_peaks/filt_peaks/seurat_object_with_meta.rds"
BED_OUT="$HOME/UMAP"
SCRIPT="$HOME/UMAP/scripts/normalization.R"

source /net/sakaue/vol1/home/avnim3/miniconda3/etc/profile.d/conda.sh
conda activate r_multiome

Rscript ${SCRIPT}  \
        --seurat ${SEURAT} \
        --bed_out ${BED_OUT}