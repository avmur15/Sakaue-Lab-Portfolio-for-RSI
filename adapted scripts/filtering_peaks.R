# Original author: Dr. Dredge
# Adapted by: Avni Murarka
# Date: Summer 2026
#
# Purpose:
# This file takes cbinds the matrices created in the feature_matrix.R script, filters them, and then saves them
#
# My contributions:
# - Dr. Dredge's previous script didn't use cbind to bind the matrices since he dealt with data with fewer cell types - so I wrote and implemented the cbind code
# - I wrote the convention check and all the print statement due to bugs with the code
# - I wrote the parts that save the filtered peaks and then the entire peak x cell matrix
# Retained components: Option__list and arg_parse sections, the loading peaks section, fraction accesibility and null model sections, the ChromatinAssay section

library(optparse)
library(Signac)
library(Seurat)
library(GenomicRanges)
library(rtracklayer)
library(MatrixExtra)
library(GenomeInfoDb)

option_list <- list(make_option(c('--barcodes'), help = 'barcodes for these cells', default = ''),
                    make_option(c('--bed_in'), help = 'path for raw BED files', default = ''),
                    make_option(c('--bed_out'), help = 'path for filtered BED files', default = ''),
                    make_option(c('--model'), help = 'zero-inflated beta distribution model parameters', default = ''),
                    make_option(c('--temp_dir'), help = 'path for temporary matrices', default = ''))

option.parser <- OptionParser(option_list = option_list)
opt <- parse_args(option.parser)

# load peaks
peaks_ct <- import(opt$bed_in, format = "BED")
seqlevelsStyle(peaks_ct) <- "UCSC"
chroms <- paste0("chr", c(1:22, "X"))
peaks_ct <- keepSeqlevels(peaks_ct, chroms, pruning.mode = "coarse")
peaks_ct <- peaks_ct[seqnames(peaks_ct) %in% chroms]

# cbind individual cell type matrices to create one for entire HDMA dataset
matrix_files <- list.files(opt$temp_dir, pattern = "^matrix_part_.*\\.rds$", full.names = TRUE)
matrix_files <- matrix_files[order(as.numeric(gsub(".*_part_([0-9]+)\\.rds$", "\\1", matrix_files)))]
matrix_list <- lapply(matrix_files, readRDS)
counts_ct <- do.call(cbind2, matrix_list)
rm(matrix_list)
gc()

sum(counts_ct)

# make sure chromsome naming conventions between peak set and matrix match
rownames(counts_ct) <- gsub(":", "-", rownames(counts_ct))
peak_ids <- paste(seqnames(peaks_ct), start(peaks_ct), end(peaks_ct), sep = "-")
names(peaks_ct) <- peak_ids

# intersect common peaks to ensure exact 1-to-1 matching in content and order
common_peaks <- intersect(names(peaks_ct), rownames(counts_ct))

if (length(common_peaks) == 0) {
  stop("ERROR: Zero matching peaks between matrix and BED file!")
}

counts_ct <- counts_ct[common_peaks, ]
peaks_ct <- peaks_ct[common_peaks]

# compute fraction of accessibility per bin per cell and subsample
peak_access <- counts_ct > 0
peak_frac <- Matrix::rowSums(peak_access) / ncol(peak_access)

# load empirical null distribution model
model <- readRDS(opt$model)
alpha <- model$alpha
beta  <- model$beta

# apply qc
# threshold <- alpha + (beta * log1p(peak_frac)) - this is what was used for the RA gastruloid, way too strict for this dataset
threshold <- 15
pass_qc <- Matrix::rowSums(counts_ct > 0) >= threshold

counts_filtered <- counts_ct[pass_qc, ]
peaks_filtered <- peaks_ct[pass_qc]

print("Summary of peak_frac:")
print(summary(peak_frac))

print("Summary of threshold:")
print(summary(threshold))

print("Model parameters (alpha, beta):")
print(c(alpha, beta))

sum(pass_qc)

# save the filtered peaks in a .bed file and the matrix in the matrix format and as a seurat object
matrix_out_path <- file.path(opt$bed_out, "filtered_matrix.rds")
saveRDS(counts_filtered, file = matrix_out_path)

bed_out_path <- file.path(opt$bed_out, "filtered_peaks.bed")
export(peaks_filtered, con = bed_out_path, format = "BED")

head(rownames(counts_filtered))
head(granges(peaks_filtered))
sum(counts_filtered)

chrom_assay <- CreateChromatinAssay(
   counts = counts_filtered,
   ranges = peaks_filtered,
   genome = "hg38"
)

seurat_obj <- CreateSeuratObject(
   counts = chrom_assay,
   assay = "peaks"
)

saveRDS(seurat_obj, file = file.path(opt$bed_out, "seurat_object.rds"))

meta <- read.csv("/net/hamazaki/vol1/hGas_multiome/IGVF/winston/March2026/comp_embryo_fetal_adult/pseudobulking_analysis_avni/hdma_avni/filtering_peaks/keys/l1meta.csv")
rownames(meta) <- meta$barcode
seurat_obj <- AddMetaData(object = seurat_obj, metadata = meta)


saveRDS(seurat_obj, file = file.path(opt$bed_out, "seurat_object_with_meta.rds"))