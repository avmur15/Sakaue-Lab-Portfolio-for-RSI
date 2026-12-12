# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Inputs tissue-specific fragment files and cell-type-specific barcode files to create cell-type-specific, sorted fragment files for 203 cell types

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N frag_by_ct_hdma
#$ -l mfree=8G,h_rt=06:00:00
#$ -pe serial 5
#$ -t 1-203:1
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_frag_by_ct/frag_by_ct_array.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_frag_by_ct/frag_by_ct_array.err
#$ -M avnimurarka@outlook.com
#$ -m n

home="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_frag_by_ct"
bar_list="${home}/barcode_files_list.txt"
bar=$(sed -n "${SGE_TASK_ID}p" "${barcode_files_list.txt}")
ct=$(basename "${bar}" .txt)
tissue=${ct:0:2}
out="${home}/${ct}_frag.sorted.bed"

awk -v bcfile="${bar}" '
    BEGIN {
      FS=OFS="\t";
      while ((getline line < bcfile) > 0) bc[line]=1
    }
    !/^#/ && ($4 in bc) && ($1 ~ /^chr([1-9]|1[0-9]|2[0-2]|X|Y)$/) {
      print $1, $2, $3, $4
    }
' ${home}/../frag_comb/${tissue}.tsv \
| LC_ALL=C sort --parallel=5 -S 4G -k1,1 -k2,2n \
> "${out}"