# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Runs a python script that took the metadata and created barcode files for each of the L1 cell types for HDMA

#!/bin/bash
#$ -cwd
#$ -S /bin/bash
#$ -P sage
#$ -N bar_by_ct
#$ -l mfree=2G,h_rt=00:30:00
#$ -o /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_barcodes/bar_by_ct.out
#$ -e /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_barcodes/bar_by_ct.err
#$ -M avnimurarka@outlook.com
#$ -m e

/net/sakaue/vol1/home/avnim3/miniconda3/bin/python /net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/l1_barcodes/make_bar.py