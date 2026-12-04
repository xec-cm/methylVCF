#' @section Regional methylation queries:
#' 1. Use [inspectMethylVcf()] to inspect a local VCF or gVCF. The result
#'    includes the detected caller, sample IDs, contigs and index status.
#' 2. Query genomic intervals with [readMethylVcf()]. The returned `GRanges`
#'    retains reported methylation fractions, read depths and source
#'    coordinates.
#' 3. Compare reference methylation across samples with [asMethylExperiment()].
#'    Its `RangedSummarizedExperiment` stores fractions backed by positive
#'    informative depth in the `fraction` assay.
#'
#' @examples
#' file <- system.file(
#'     "extdata", "dragen-multisample.g.vcf", package = "methylVCF"
#' )
#' info <- inspectMethylVcf(file)
#' region <- GenomicRanges::GRanges("chr21", IRanges::IRanges(13204474L))
#' calls <- readMethylVcf(file, region, format = info$format)
#' experiment <- asMethylExperiment(calls)
#' SummarizedExperiment::assay(experiment, "fraction")
#'
#' @seealso
#' - `vignette("methylVCF")` for a regional comparison of two samples.
#' - `vignette("input-vcf")` for input files and import diagnostics.
#' - `vignette("dragen-hg002")` for a DRAGEN case study.
#' @md
"_PACKAGE"
