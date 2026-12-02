#!/bin/bash
#SBATCH --job-name=riparian
#SBATCH --partition=pshort_el8
#SBATCH --cpus-per-task=2
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --account=vkiran
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err
set -euo pipefail

WORKDIR=/data/users/vkiran/assembly_annotation_course/annotation
COURSEDIR=/data/courses/genome_annotation_resources/2026
GENESPACE_SIF="$COURSEDIR/containers/genespace_latest.sif"
TMPDIR="$WORKDIR/output/comparisons/GENESPACE_R_tmp"
mkdir -p "$TMPDIR"
cd "$WORKDIR"

apptainer exec --cleanenv \
    --bind /data --bind "$WORKDIR" \
    --bind "$TMPDIR":/temp --env TMPDIR=/temp --pwd "$WORKDIR" \
    "$GENESPACE_SIF" Rscript "$WORKDIR/scripts/14-riparian.R"


