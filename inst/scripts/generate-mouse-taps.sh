#!/usr/bin/env bash
set -euo pipefail

# Run in a scratch directory with the five pinned inputs in scripts/README.md.
# Rastair 2.2.0. Copyright © 2025, University of Oxford.
rastair call --threads 2 --fasta-file test.fasta.gz \
    --region chr19:6103156-6143156 --no-ml --all --cpgs-only \
    --vcf-info-fields SC5,CPG,CPGnovo \
    --vcf-format-fields GT,M5mC,DPM5mC,ADM5mC \
    --vcf biological.vcf test.bam

# Restore chromosome lengths from the reference used to align the reads.
bcftools reheader -f test.fasta.gz.fai -o biological-reheader.vcf biological.vcf
bgzip -c biological-reheader.vcf > rastair-mouse-taps.vcf.gz
tabix -p vcf rastair-mouse-taps.vcf.gz
