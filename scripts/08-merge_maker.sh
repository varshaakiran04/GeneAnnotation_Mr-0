#!/bin/bash
#SBATCH --job-name=Maker_merge
#SBATCH --partition=pshort_el8
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --account=vkiran
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err
set -euo pipefail

WORKDIR="$SLURM_SUBMIT_DIR"
COURSEDIR=/data/courses/genome_annotation_resources/2026
MAKER_SIF="$COURSEDIR/containers/MAKER_3.01.03.sif"
OUTDIR="$WORKDIR/output/MAKER"
mkdir -p "$OUTDIR/tmp"
cd "$OUTDIR"
shopt -s nullglob
INDEXES=(*.maker.output/*_master_datastore_index.log)
test "${#INDEXES[@]}" -eq 1
INDEX="${INDEXES[0]}"

run() {
    apptainer exec --cleanenv --env TMPDIR=/tmp --bind "$OUTDIR/tmp":/tmp \
        --bind "$COURSEDIR" --bind "$WORKDIR" --pwd "$OUTDIR" "$MAKER_SIF" "$@"
}
run gff3_merge -d "$INDEX" -o assembly.all.maker.gff
run gff3_merge -n -d "$INDEX" -o assembly.all.maker.noseq.gff
run fasta_merge -d "$INDEX" -o assembly
