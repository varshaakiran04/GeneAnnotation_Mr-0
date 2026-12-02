library(GENESPACE)
wd <- "/data/users/vkiran/assembly_annotation_course/annotation/output/comparisons/GENESPACE"
focal_genome <- "Mr_0"
load(file.path(wd, "results", "gsParams.rda")) # Loads gsParam.
dir.create(file.path(wd, "processed_riparian"), showWarnings = FALSE)

# Scaffolds to flip for display. Start with NULL; after the first run, replace with e.g.
# flips <- data.frame(genome = focal_genome, chr = c("contig_12", "contig_50"))
flips <- data.frame(genome = focal_genome,
                    chr = c("contig_20", "contig_24", "contig_26", "contig_35", "contig_36",
                            "contig_40", "contig_43", "contig_45", "contig_46", "contig_49",
                            "contig_51", "contig_53", "contig_64", "contig_73", "contig_74",
                            "contig_82", "contig_83"))

# Your accession vs TAIR10
plot_riparian(
    gsParam,
    genomeIDs = c("TAIR10", focal_genome),
    refGenome = "TAIR10",
    reorderBySynteny = TRUE,
    pdfFile = file.path(wd, "processed_riparian", "my_accession_vs_TAIR10.pdf")
)

# Oriented version (identical to the first while flips is NULL)
plot_riparian(
    gsParam,
    genomeIDs = c("TAIR10", focal_genome),
    refGenome = "TAIR10",
    reorderBySynteny = TRUE,
    syntenyWeight = 1,
    invertTheseChrs = flips,
    pdfFile = file.path(wd, "processed_riparian", "my_accession_vs_TAIR10_oriented.pdf")
)

# All five genomes
plot_riparian(
    gsParam,
    refGenome = "TAIR10",
    reorderBySynteny = TRUE,
    syntenyWeight = 1,
    invertTheseChrs = flips,
    scalePlotWidth = 1.5,
    pdfFile = file.path(wd, "processed_riparian", "all_genomes_TAIR10.pdf")
)

