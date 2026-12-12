# Original author: Dr. Dredge
# Adapted by: Avni Murarka
# Date: Summer 2026
#
# Purpose:
# The script calls peaks on a cell-type-specific peak set, trims and merges peaks, and runs iterative overlap filtering to create a final cell-type-specific peak set.
#
# My contributions:
# - I wrote specifically: the SGE job tag at the beginning, the activation of the conda environment (and the creation of the conda environment), the MACS2 callpeak function
# - I also encoded an FDR table for the FDR scheme to be applied and created the indexes and references used by the job
# - Adapted this script multiple times to test new peak set creation approaches and FDR schemes during troubleshooting
#
# Retained components: The trimming and merging of peaks along with iterative overlap filtering

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N call_peaks_hdma
#$ -l mfree=30G,h_rt=04:00:00
#$ -t 1-203:1
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_peaks/call_peaks_by_ct_array.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_peaks/call_peaks_by_ct_array.err

HOME="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_peaks"
OUTDIR="$HOME"
BED_FILE=$(sed -n "${SGE_TASK_ID}p" "$HOME/fragfiles.txt")
CELL_TYPE=$(basename "$BED_FILE" _frag.sorted_down.bed)
PREFIX="$CELL_TYPE"
PROJ="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_peaks"
MAX_SUBPEAK="$PROJ/scripts/max_sub_peak.py"
PEAK_ITERATIVE_OVERLAP="$PROJ/scripts/peak_iter_overlap.py"
FDR_FILE="$HOME/fdr.txt"
QVAL=$(awk -v ct="$CELL_TYPE" '$1 == ct {print $2}' "$FDR_FILE")
NARROWPEAK="$OUTDIR/${PREFIX}_peaks.narrowPeak"
BEST_PEAK="${NARROWPEAK%.narrowPeak}_bestSubPeak.narrowPeak"
TO_USE_PEAKS="$OUTDIR/${PREFIX}_peaks_toUse.bed"
FINAL_PEAKS="$OUTDIR/${PREFIX}_peaks_finalIterative.bed"
DOWN_FILE="${BED_FILE%.bed}_down.bed"

source /net/sakaue/vol1/home/avnim3/miniconda3/etc/profile.d/conda.sh
conda activate macs2

# call peaks with MACS2
macs2 callpeak \
  -t "${BED_FILE}" \
  -f BEDPE \
  -n "${PREFIX}" \
  --outdir "${OUTDIR}" \
  --call-summits \
  --keep-dup all \
  --g hs \
  -q "${QVAL}"

# select best subpeak
python "${MAX_SUBPEAK}" "${NARROWPEAK}" -peak

# trim, merge, and re-trim peaks
awk -v OFS="\t" -v trim=100 '{
    summit = $2 + $10
    start = summit - trim
    end = summit + trim
    if (start < 0) start = 0
    print $1, start, end, ".", $5
}' "${BEST_PEAK}" \
| sort -k1,1 -k2,2n > "${TO_USE_PEAKS}"

# iterative overlap filtering
python "${PEAK_ITERATIVE_OVERLAP}" "${TO_USE_PEAKS}" -outFile "${FINAL_PEAKS}"