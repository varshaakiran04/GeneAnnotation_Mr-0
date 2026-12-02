# Genome annotation of *Arabidopsis thaliana* (Mr-0)

Scripts for the Organization and Annotation of Eukaryotic Genomes course (University of Bern), run on the IBU HPC cluster with SLURM and Apptainer containers.

- **Accession:** Mr-0 (genetic group "Africa", Lian et al.)
- **Genome:** Flye assembly from the assembly course (138.9 Mb, 64 contigs)
- **Transcript evidence:** Trinity transcriptome from the assembly course
- **Reference:** *A. thaliana* TAIR10 (Col-0)

## Pipeline

| Step | Tool | Version | Purpose |
|---|---|---|---|
| TE annotation | EDTA | 2.3.0 | De novo TE library and genome-wide TE annotation |
| TE classification | TEsorter | 1.3.0 | Copia/Gypsy clades (REXdb plant), for intact LTRs and the TE library |
| TE dating | parseRM, R | course scripts | Divergence landscape; insertion age T = K / 2r (r = 8.22 × 10⁻⁹) |
| Visualisation | circlize (R) | R 4.4 container | TE and gene density along the 20 largest contigs |
| Gene annotation | MAKER | 3.01.03 | Gene models from transcript and protein evidence, AUGUSTUS (arabidopsis) |
| Domains | InterProScan | 5.70 | Pfam domains and GO terms |
| Quality | BUSCO, AGAT | 5.4.2, 1.4.1 | Annotation completeness (brassicales_odb10) and gene statistics |
| Functional annotation | BLAST+ | 2.15.0 | Homology to reviewed plant UniProt and TAIR10 |
| Comparative genomics | GENESPACE | course container | Synteny, orthology and pangenome with TAIR10, Kar-1, Etna-2, Est-0 |

## Scripts

Run in numerical order.

| Script | What it does |
|---|---|
| `scripts/01-run_EDTA.sh` | EDTA TE annotation |
| `scripts/02-run_TEsorter_full_length_LTRs.sh` | TEsorter on intact LTR retrotransposons |
| `scripts/03-full_length_LTRs_identity_copy.R` | LTR identity plots per clade (course script) |
| `scripts/04-annotation_circlize.R` | Circos plots: TE density, Athila/CRM, genes vs TEs |
| `scripts/04b-TEsorter_TElib.sh` | Extract Copia/Gypsy from the TE library and classify with TEsorter |
| `scripts/04c-clade_abundance.R` | Copies and bp per Copia/Gypsy clade in the genome |
| `scripts/05-parseRM.pl` | Bin RepeatMasker divergence into 1 % classes (course script) |
| `scripts/06-plot_div.R` | TE landscape plot with insertion ages |
| `scripts/07-run_maker.sh` | MAKER gene annotation |
| `scripts/08-merge_maker.sh` | Merge MAKER output into genome-wide GFF/FASTA |
| `scripts/09-run_interproscan.sh` | InterProScan (Pfam, GO) |
| `scripts/10-run_busco_annotation.sh` | BUSCO on the longest protein and transcript per gene |
| `scripts/11-run_blastp.sh` | BLASTP against UniProt and TAIR10 |
| `scripts/12-genespace.R`, `12-run_genespace.sh` | GENESPACE run |
| `scripts/13-process_pangenome.R`, `13-run_process_pangenome.sh` | Pangenome summary and copy-variable genes (course script) |
| `scripts/14-riparian.R`, `14-run_riparian.sh` | Riparian plots, with reverse-oriented contigs flipped |

## Notes

- Jobs were submitted with `sbatch` from the project root; resources are set in the `#SBATCH` lines of each script.
- Short steps were run interactively with `srun`: `samtools faidx`; removing 0 % divergence hits before parseRM; MAKER ID renaming, InterProScan merge, AED, quality filter and longest-isoform selection; AGAT statistics; `maker_functional`; GENESPACE input files.
- BLAST reports UniProt hits as bare accessions, but `maker_functional` expects full FASTA IDs (`sp|ACC|NAME`). The best-hit table was remapped first; otherwise every protein is labelled "unknown".
- EDTA reached the 96 GB memory limit near the end of annotation; following course guidance, its output was used as produced.
- Large outputs (GFF, FASTA, plots) are not included in this repository.

## Results summary (Mr-0)

| Metric | Value |
|---|---|
| TE content | 13.8 % (Gypsy 4.75 %, Helitron 3.72 %, Copia 1.52 %) |
| Main clades | Athila (66 % of Gypsy), Ale (45 % of Copia) |
| Genes (after filtering) | 28,396 |
| AED ≤ 0.5 | 95.7 % |
| BUSCO, annotation / genome | 96.6 % / 99.9 % |
| Proteins with TAIR10 / UniProt hit | 98.4 % / 72.9 % |

Gypsy (mostly Athila) forms dense blocks in gene-poor, likely centromeric regions, and most of it comes from a burst about 5 Myr ago, while Copia was active more recently. FLC is present as a full-length model, and FRIGIDA is full length (645 aa), unlike the truncated Col-0 allele. Gene order is highly conserved with TAIR10; the only exception, contig_45 joining chromosomes 4 and 3, is most likely an assembly misjoin.

