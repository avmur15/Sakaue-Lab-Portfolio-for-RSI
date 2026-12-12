# Original author: Dr. Dredge
# Adapted by: Avni Murarka
# Date: Summer 2026
#
# Purpose:
# This file takes the fragments, barcodes, and peaks to create a peak x cell matrix
#
# My contributions:
# - I wrote everything after the option_list and arg_parse sections 
#
# Retained components: Option__list and arg_parse sections

library(optparse)
library(Signac)
library(Seurat)
library(GenomicRanges)
library(rtracklayer)
library(Matrix)
library(GenomeInfoDb)
library(future)
library(future.apply)
library(Rsamtools)

option_list <- list(make_option(c('--task_id'), type = 'integer', default = NULL, help = 'SGE TASK ID'),
                    make_option(c('--barcodes'), help = 'barcodes for these cells', default = ''),
                    make_option(c('--frag_obj'), help = 'fragment object for all cells', default = ''),
                    make_option(c('--bed_in'), help = 'path for raw BED files', default = ''),
                    make_option(c('--temp_dir'), type = 'character', help = 'Directory to save output RDS matrices'))

option.parser <- OptionParser(option_list = option_list)
opt <- parse_args(option.parser)

# load data
frag_paths <- readLines(opt$frag_obj)
key_df <- read.table(opt$barcodes, header = FALSE, col.names = c("celltype", "barcodes_path"))

# chooses cell type based on SGE task id
f_path <- frag_paths[opt$task_id]
b_path <- key_df$barcodes_path[opt$task_id]
bc <- readLines(b_path)

# load peaks
peaks_ct <- import(opt$bed_in, format = "BED")
seqlevelsStyle(peaks_ct) <- "UCSC"

# cleans up chromosome naming
frag_header <- headerTabix(f_path)
frag_seqlevels <- frag_header$seqnames
frag_seqlevels <- paste0("chr", gsub("^chr", "", frag_seqlevels))

# finds chromosomes present in both peak and fragment object
chroms <- paste0("chr", c(1:22, "X"))
valid_chroms <- intersect(intersect(seqlevels(peaks_ct), frag_seqlevels), chroms)

# drops any non-standard chromosomes
peaks_ct <- keepSeqlevels(peaks_ct, valid_chroms, pruning.mode = "coarse")

# trims peaks that extend past the start and end boundaries of their chromosomes
seqlengths(peaks_ct) <- getChromInfoFromUCSC("hg38")$size[match(seqlevels(peaks_ct), getChromInfoFromUCSC("hg38")$chrom)]
peaks_ct <- trim(peaks_ct)

peaks_ct <- peaks_ct[seqnames(peaks_ct) %in% chroms]

# creates fragment object from fragment and barcode files from that cell type
frag_obj <- CreateFragmentObject(
  path = f_path,
  cells = bc,
  validate.fragments = FALSE
)

# creates peak x cell feature matrix
partial_counts <- FeatureMatrix(fragments = frag_obj, features = peaks_ct, process_n = 10000)

# saves the peak x cell feature matrix
matrix_out_path <- file.path(opt$temp_dir, sprintf("matrix_part_%03d.rds", opt$task_id))
saveRDS(partial_counts, file = matrix_out_path)