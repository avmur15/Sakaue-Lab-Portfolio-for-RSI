# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Creates a UMAP from the normalized seurat object

library(Seurat)
library(Signac)
library(Matrix)
library(tidyverse)

seurat <- readRDS("/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/UMAP/seurat_object_normalized.rds")

Reductions(seurat)
ncol(seurat)

seurat <- RunUMAP(object = seurat, reduction = 'lsi', dims = 2:50, n.neighbors = 15)
seurat <- FindNeighbors(object = seurat, reduction = 'lsi', dims = 2:50)
seurat <- FindClusters(object = seurat, verbose = FALSE, resolution = 0.5, algorithm = 3)
plot <- DimPlot(object = seurat, reduction = "umap", group.by = "ct", label = TRUE)
ggsave("/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/UMAP/umapct.png", plot = plot, width = 8, height = 6, dpi = 300)