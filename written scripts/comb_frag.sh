# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Extracts all the raw fragment files and then combines them into tissue-specific fragment files

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N comb_frag
#$ -l mfree=4G,h_rt=03:30:00
#$ -t 1-12:1
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/frag_comb/comb_frag.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/frag_comb/comb_frag.err
#$ -M avnimurarka@outlook.com
#$ -m e

home="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni"
tissue_list="${home}/frag_comb/tissue_list.txt"
tissue=$(sed -n "${SGE_TASK_ID}p" "${tissue_list}")
out="${home}/frag_comb/${tissue}.tsv"

for file_path in ${home}/raw_data/fragments/${tissue}/*.tsv.gz; do
        prefix=$(basename "${file_path}" .fragments.tsv.gz)
        zcat "${file_path}" \
           | awk -v p="${prefix}" 'BEGIN{FS=OFS="\t"} !/^#/ { $4 = p "#" $4; print }'
done > "${out}"