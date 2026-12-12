# Author: Avni Murarka
# Authorship: Independently written under mentorship.
#
# Purpose:
# Normalizes the data, finds the top features, and performs SVD to create a normalized seurat object and a DepthCor and ElbowPlot

library(Seurat)
library(Signac)
library(Matrix)
library(optparse)
library(tidyverse)

option_list <- list(make_option(c('--seurat'), help = 'Feature Matrix stored in seurat object', default = ''),
                    make_option(c('--bed_out'), help = 'Out directory for normalized and dimension reduced seurat object', default = ''))

option.parser <- OptionParser(option_list = option_list)
opt <- parse_args(option.parser)

seurat <- readRDS(opt$seurat)

DefaultAssay(seurat) <- "peaks"

seurat <- RunTFIDF(seurat)
seurat <- FindTopFeatures(seurat, min.cutoff = 'q75')
seurat <- RunSVD(seurat, n = 50)

saveRDS(seurat, file = file.path(opt$bed_out, "seurat_object_normalized.rds"))

plot <- DepthCor(seurat)
ggsave(file.path(opt$bed_out, "depth_cor.png"), plot = plot)

p <- ElbowPlot(seurat, ndims = 50, reduction = "lsi")
ggsave(file.path(opt$bed_out, "elbow_plot.png"), plot = p)