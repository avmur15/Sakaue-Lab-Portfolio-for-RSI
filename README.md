# Sakaue-Lab-Portfolio-for-RSI
Computational algorithms for single-cell ATAC-seq analysis, pseudobulking, peak calling, and union peak set construction for HDMA and DESCARTES

Harmonizing Fetal and Gastruloid Chromatin Accessibility Data
Research mentor: Dr. Winston Herschler Dredge
Principal investigator: Dr. Saori Sakaue

Project overview
During my summer internship, I worked on creating comparable peak sets from two human fetal single-cell chromatin accessibility (scATAC-seq) datasets to support downstream developmental harmonization with an RA-gastruloid dataset. This portfolio primarily documents my work with the Human Developmental Multiomic Atlas (HDMA). My broader project also involved the DESCARTES dataset.

My contributions included pseudobulking raw fragment files, calling peaks, creating a union peak set, and developing genomic features and UMAPS. I also comparing peak-calling FDR thresholds, troubleshooting discrepancies with published peak sets, and generated visualizations.

Repository contents
- Written Scripts: Scripts I wrote for metadata processing, barcode extraction, pseudobulking, downsampling, union peak construction, matrix processing, normalization and UMAP visualization
- Adapted Scripts: Existing lab scripts I modified for peak calling (call_peaks_by_ct_array.sh), feature matrix construction (feature_matrix.R) and peak filtering (filtering_peaks.R)
- Presentations and visualizations: Research presentations, progress reports, and analytical figures I created and gave during my internship


Presentations and visualizations
- Harmonizing fetal and gastruloid chromatin accessibility data: The 15-minute presentation I gave during a lab meeting at the end of my internship summarizing my research
- Troubleshooting peaks P1, P2, P3: Investigation of discrepancies between generated and published peak sets
- Plots about Fragments and Plots about Peaks: Data analysis and visualizations on fragment counts, cell counts, and peak counts

The written scripts include job scripts that run other scripts I wrote or that are adapted. The adapted scripts are built upon code my mentor had preivously written or received.

This repository is a research portfolio rather than a complete reproducible pipeline. Some mentor-provided scripts, datasets, and source code for exploratory figures are not included. Presentations on progress may contain elements that were later revised.

Acknowledgments
I thank Dr. Winston Dredge for his mentorship and computational guidance, and Dr. Saori Sakaue and the Sakaue Lab for the opportunity to contribute to this research.