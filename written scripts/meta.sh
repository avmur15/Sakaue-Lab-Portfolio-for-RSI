# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Added L1 annotations to the data using a supplementary table on the table (Table S2) to get a table with cell barcode, cluster, organ_code, and L1 cell type annotation

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N metadata
#$ -l mfree=2G,h_rt=00:30:00
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/meta/metadata.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/meta/metadata.err
#$ -M avnimurarka@outlook.com
#$ -m e

HOME="/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/meta"
MAP="${HOME}/cluster_ct.csv"
META="${HOME}/../raw_data/per_cell_meta.csv"
OUT="${HOME}/l1_meta.csv"
DELIM=","

awk -F, 'NR==FNR { map[$1]=$2; next }
         FNR==1  { for(i=1;i<=NF;i++) if($i=="cluster") c=i; print $0",ct"; next }
                 { print $0","map[$c] }' \
    "$MAP" "$META" > "$OUT