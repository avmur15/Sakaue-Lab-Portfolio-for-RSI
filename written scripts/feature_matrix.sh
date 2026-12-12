# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Runs the feature_matrix.R script to make peak x cell matrices for each cell type

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N feature_matrix_hdma
#$ -l mfree=32G,h_rt=08:00:00
#$ -t 1-203:1
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/filtering_peaks/logs/fm.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/filtering_peaks/logs/fm.err
#$ -M avnimurarka@outlook.com
#$ -m n

BASE_DIR="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni"
SCRIPT="$BASE_DIR/filtering_peaks/scripts/feature_matrix.R"
FRAG_OBJ="$BASE_DIR/filtering_peaks/keys/frag_obj.txt"
KEY="$BASE_DIR/filtering_peaks/keys/cell_type_barcodes_key.txt"
RAW_BED_PATH="$BASE_DIR/l1_union_set/hdma_peaks_final.bed"
TEMP_DIR="$BASE_DIR/filtering_peaks/temp_matrices"

source /net/sakaue/vol1/home/avnim3/miniconda3/etc/profile.d/conda.sh
conda activate r_multiome

Rscript ${SCRIPT}  \
        --task_id ${SGE_TASK_ID} \
        --barcodes ${KEY} \
        --frag_obj ${FRAG_OBJ} \
        --bed_in ${RAW_BED_PATH} \