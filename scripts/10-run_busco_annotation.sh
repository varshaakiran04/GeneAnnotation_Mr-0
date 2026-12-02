#!/bin/bash
#SBATCH --job-name=BUSCO_annotation
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=03:00:00
#SBATCH --account=vkiran
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err
set -euo pipefail

WORKDIR="$SLURM_SUBMIT_DIR"
FINALDIR="$WORKDIR/output/MAKER/final"
protein="assembly.all.maker.proteins.fasta"
transcript="assembly.all.maker.transcripts.fasta"
cd "$FINALDIR"

module load BUSCO/5.4.2-foss-2021a
export PYTHONNOUSERSITE=1

# Run BUSCO on the LONGEST protein and transcript sequences
busco -i "${protein}.renamed.longest.fasta" -l brassicales_odb10 -o busco_proteins -m proteins -c 4
busco -i "${transcript}.renamed.longest.fasta" -l brassicales_odb10 -o busco_transcripts -m transcriptome -c 4
