# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Runs the filtering_peaks.R script to create a union peak x cell matrix

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N filt_peaks_hdma
#$ -l mfree=50G,h_rt=00:30:00
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/filtering_peaks/logs/filt_peaks.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/filtering_peaks/logs/filt_peaks.err
#$ -M avnimurarka@outlook.com
#$ -m ea

BASE_DIR="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni"
SCRIPT="$BASE_DIR/filtering_peaks/scripts/filtering_peaks.R"
KEY="$BASE_DIR/filtering_peaks/keys/cell_type_barcodes_key.txt"
MODEL="$BASE_DIR/filtering_peaks/empirical_null_distribution/model.rds"
RAW_BED_PATH="$BASE_DIR/l1_union_set/hdma_peaks_final.bed"
FILT_BED_PATH="$BASE_DIR/filtering_peaks/filt_peaks"
TEMP_DIR="$BASE_DIR/filtering_peaks/temp_matrices"

source /net/sakaue/vol1/home/avnim3/miniconda3/etc/profile.d/conda.sh
conda activate r_multiome

Rscript ${SCRIPT}  \
        --barcodes ${KEY} \
        --bed_in ${RAW_BED_PATH} \
        --bed_out ${FILT_BED_PATH} \
        --model ${MODEL} \
        --temp_dir ${TEMP_DIR}