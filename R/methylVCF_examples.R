#' Example methylation VCF files
#'
#' The package installs five VCF files in `extdata`. Four small examples
#' illustrate how callers encode methylation. The fifth contains regional
#' measurements from mouse embryonic stem cells and has a Tabix index.
#'
#' @name methylVCF_examples
#' @docType data
#' @format Two plain-text DRAGEN gVCFs, two plain-text Rastair VCFs and
#'   one BGZF-compressed Rastair VCF with a Tabix index (`.tbi`).
#' @aliases dragen-example.g.vcf
#' @aliases dragen-multisample.g.vcf
#' @aliases rastair-example.vcf
#' @aliases rastair-2.2.0-synthetic.vcf
#' @aliases rastair-mouse-taps.vcf.gz
#' @aliases rastair-mouse-taps.vcf.gz.tbi
#'
#' @section File origins:
#' - `dragen-example.g.vcf` reconstructs a reference block from
#'   [Illumina's methylation annotation example](https://illumina.github.io/IlluminaConnectedAnnotationsDocumentation/core-functionality/methylation-annotation/)
#'   and adds artificial variants. `dragen-multisample.g.vcf` uses that
#'   block with two artificial samples to illustrate how coverage and
#'   phased genotype order can differ between samples.
#' - `rastair-example.vcf` contains records written for methylVCF against
#'   the [Rastair 2.3.0-rc1 example header](https://github.com/bsbludwig/rastair/blob/23d096617e3f9f46bd9405b16518b2111868c02b/tests/snapshots/call_cli__vcf_with_all_fields.snap).
#'   The script `generate-vcf-examples.py` writes these three curated files.
#' - `rastair-2.2.0-synthetic.vcf` contains calls from Rastair 2.2.0 on
#'   an artificial reference and reads created with a fixed seed by
#'   `generate-rastair-fixture.py`.
#' - `rastair-mouse-taps.vcf.gz` contains 1,901 records on mouse chromosome
#'   19 (mm10, positions 6,103,156 to 6,143,156). The TAPS reads are from
#'   [Liu et al. (2019)](https://doi.org/10.1038/s41587-019-0041-2),
#'   [GEO sample GSM3454335](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSM3454335)
#'   in study GSE112520. The script `generate-mouse-taps.sh` runs Rastair
#'   2.2.0 on the [regional alignment and reference](https://github.com/bsbludwig/rastair/tree/23d096617e3f9f46bd9405b16518b2111868c02b/tests/data),
#'   restores the reference contig lengths, compresses the VCF with
#'   BGZF and creates the companion `.tbi` index.
#'
#' @section Attribution and licensing:
#' The package's MIT licence covers the generation scripts and the artificial
#' records authored for methylVCF. The reconstructed DRAGEN block is
#' attributed to the Illumina example linked above. Rastair software is
#' copyright © 2025, University of Oxford,
#' and is available under its [non-commercial use licence](https://github.com/bsbludwig/rastair/blob/23d096617e3f9f46bd9405b16518b2111868c02b/LICENSE.txt).
#' The upstream test-data directory does not specify a separate data
#' licence for the mouse alignment or reference. Cite Liu et al. and the
#' GEO accession when using the mouse measurements.
#'
#' @details
#' The installed `scripts/README.md` gives the generation commands, tool
#' versions and checksums. Locate it with
#' `system.file("scripts", "README.md", package = "methylVCF")`.
#'
#' @examples
#' file <- system.file("extdata", "rastair-mouse-taps.vcf.gz", package = "methylVCF", mustWork = TRUE)
#' inspect_methyl_vcf(file)$index$type
#'
#' @seealso [inspect_methyl_vcf()], [read_methyl_vcf()]
#' @keywords datasets
#' @md
NULL
