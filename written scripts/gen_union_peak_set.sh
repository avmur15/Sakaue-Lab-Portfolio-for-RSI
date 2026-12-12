# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Inputs all the cell-type-specific peak sets, merges them, sorts them, and runs an iterative overlap algorithm to get a union peak set

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N gen_union_peak_set
#$ -l mfree=25G,h_rt=05:00:00
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_union_set/gups.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_union_set/gups.err
#$ -M avnimurarka@outlook.com
#$ -m e

HOME="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_peaks"
PEAK_ITER_OVER="$HOME/scripts/peak_iter_overlap.py"
OUT="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_union_set"
MERGED="$OUT/hdma_peaks_merged.bed"
SORTED="$OUT/hdma_peaks_merged_sorted.bed"
FINAL_PEAKS="$OUT/hdma_peaks_final.bed"

cat "${HOME}"/*_finalIterative.bed > "${MERGED}"
sort -k1,1 -k2,2n "${MERGED}" > "${SORTED}"
/net/sakaue/vol1/home/avnim3/miniconda3/bin/python "${PEAK_ITER_OVER}" "${SORTED}" -outFile "${FINAL_PEAKS}"