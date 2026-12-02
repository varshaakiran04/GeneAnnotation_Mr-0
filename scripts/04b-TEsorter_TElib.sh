#!/bin/bash
#SBATCH --job-name=TEsorter_TElib
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=02:00:00
#SBATCH --account=vkiran
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err
set -euo pipefail

COURSEDIR=/data/courses/genome_annotation_resources/2026
WORKDIR=/data/users/vkiran/assembly_annotation_course/annotation

# EDTA TE library (full-length and truncated families)
TELIB="$WORKDIR/output/EDTA/assembly.fasta.mod.EDTA.TElib.fa"
OUTDIR="$WORKDIR/output/TElib_TEsorter"

ANALYSIS_SIF="$COURSEDIR/containers/Annotation_analysis_R4.4.sif"
TESORTER_SIF="$COURSEDIR/containers/TEsorter_1.3.0.sif"

unset SINGULARITY_BIND APPTAINER_BIND SINGULARITY_TMPDIR
mkdir -p "$OUTDIR/tmp"
cd "$OUTDIR"

# extract Copia and Gypsy sequences from the TE library
apptainer exec -C --bind "$WORKDIR" --pwd "$OUTDIR" "$ANALYSIS_SIF" \
    seqkit grep -r -p "Copia" "$TELIB" > Copia_sequences.fa
apptainer exec -C --bind "$WORKDIR" --pwd "$OUTDIR" "$ANALYSIS_SIF" \
    seqkit grep -r -p "Gypsy" "$TELIB" > Gypsy_sequences.fa

# classify each set into clades with TEsorter (REXdb plant)
for fam in Copia Gypsy; do
    mkdir -p "$OUTDIR/tmp"
    apptainer exec -C --bind "$WORKDIR" --bind "$COURSEDIR" \
        --bind "$OUTDIR/tmp":/tmp --pwd "$OUTDIR" "$TESORTER_SIF" \
        TEsorter "${fam}_sequences.fa" -db rexdb-plant -p "$SLURM_CPUS_PER_TASK"
done

