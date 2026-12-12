# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Creates files from the metadata that list all the cell barcodes for each cell type at the L1 level

import os
import pandas as pd
from pathlib import Path

base_dir = Path("/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni")
out_dir = base_dir / "hdma_avni/l1_barcodes"

meta = pd.read_csv(base_dir / "hdma_avni/meta/l1meta.csv")
for file_name, group in meta.groupby("ct"):
        safe_filename = str(file_name).replace("/", "_")
        file_path = out_dir / f"{safe_filename}.txt"
        barcodes = group["cb"].dropna()
        with open(file_path, "a") as file:
                file.write("\n".join(barcodes) + "\n")