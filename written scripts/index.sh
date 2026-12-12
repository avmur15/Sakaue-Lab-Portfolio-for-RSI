# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Indexed the fragment files for future Feature Matrix creation

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N index_hdma
#$ -l mfree=5G,h_rt=02:00:00
#$ -t 1-203:1
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_index/index.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_index/index.err
#$ -M avnimurarka@outlook.com
#$ -m n

source /net/sakaue/vol1/home/avnim3/miniconda3/etc/profile.d/conda.sh
conda activate base

HOME="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_index"
FILE=$(sed -n "${SGE_TASK_ID}p" fragfiles_list.txt)
NAME=$(basename "$FILE" _frag.sorted_down.bed)

awk 'BEGIN{FS=OFS="\t"} {print $1, $2, $3, $4, 1}' "$FILE" | bgzip -c > "$HOME/${NAME}.frag.sorted.bed.gz"
tabix -p bed "$HOME/${NAME}.frag.sorted.bed.gz"