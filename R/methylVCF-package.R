#' @section Regional methylation queries:
#' 1. Use [inspect_methyl_vcf()] to inspect a local VCF or gVCF. The result
#'    includes the detected caller, sample IDs, contigs and index status.
#' 2. Query genomic intervals with [read_methyl_vcf()]. The returned `GRanges`
#'    retains reported methylation fractions, read depths and source
#'    coordinates.
#' 3. Compare samples at reference sites with [as_methyl_experiment()].
#'    Its `RangedSummarizedExperiment` stores fractions backed by positive
#'    informative depth in the `fraction` assay.
#'
#' @examples
#' file <- system.file(
#'     "extdata", "dragen-multisample.g.vcf", package = "methylVCF"
#' )
#' info <- inspect_methyl_vcf(file)
#' region <- GenomicRanges::GRanges("chr21", IRanges::IRanges(13204474L))
#' calls <- read_methyl_vcf(file, region, format = info$format)
#' experiment <- as_methyl_experiment(calls)
#' SummarizedExperiment::assay(experiment, "fraction")
#'
#' @seealso
#' - [methylVCF_examples] for the bundled files, their origins and generation scripts.
#' - `vignette("methylVCF")` for a regional comparison of two samples.
#' - `vignette("input-vcf")` for input files and import diagnostics.
#' - `vignette("regional-profile")` for a case study exploring a regional methylation profile.
#' @md
"_PACKAGE"
