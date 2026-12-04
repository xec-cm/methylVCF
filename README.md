
<!-- README.md is generated from README.Rmd. Edit README.Rmd. -->

# methylVCF <img src="man/figures/logo.png" align="right" width="140" alt="" />

<!-- badges: start -->

[![R-universe
checks](https://biocstaging.r-universe.dev/methylVCF/badges/checks)](https://biocstaging.r-universe.dev/methylVCF#checktable)
[![MIT
license](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/license/mit)
<!-- badges: end -->

**DNA methylation from VCF and gVCF, by genomic region.**

methylVCF reads 5mC measurements reported by Illumina DRAGEN 5-Base and
Rastair. Work with individual measurements as `GRanges`, or assemble
reference methylation across samples in a `RangedSummarizedExperiment`.

## Installation

methylVCF can be installed from Bioconductor:

``` r
# install.packages("BiocManager")
BiocManager::install("methylVCF", dependencies = TRUE)
```

To install the development version from GitHub:

``` r
BiocManager::install("xec-cm/methylVCF", dependencies = TRUE)
```

## Quick start

The examples use plyranges for genomic ranges and
tidySummarizedExperiment for site-by-sample tables.

Use `inspect_methyl_vcf()` to check sample names, methylation fields and
index readability before a regional query.

Build a one-base interval with plyranges and read the reported
measurements from a bundled DRAGEN gVCF.

``` r
library(methylVCF)
library(plyranges)
#> Loading required package: BiocGenerics
#> Loading required package: generics
#> 
#> Attaching package: 'generics'
#> The following objects are masked from 'package:base':
#> 
#>     as.difftime, as.factor, as.ordered, intersect, is.element, setdiff,
#>     setequal, union
#> 
#> Attaching package: 'BiocGenerics'
#> The following objects are masked from 'package:stats':
#> 
#>     IQR, mad, sd, var, xtabs
#> The following objects are masked from 'package:base':
#> 
#>     anyDuplicated, aperm, append, as.data.frame, basename, cbind,
#>     colnames, dirname, do.call, duplicated, eval, evalq, Filter, Find,
#>     get, grep, grepl, is.unsorted, lapply, Map, mapply, match, mget,
#>     order, paste, pmax, pmax.int, pmin, pmin.int, Position, rank,
#>     rbind, Reduce, rownames, sapply, saveRDS, table, tapply, unique,
#>     unsplit, which.max, which.min
#> Loading required package: IRanges
#> Loading required package: S4Vectors
#> Loading required package: stats4
#> 
#> Attaching package: 'S4Vectors'
#> The following object is masked from 'package:utils':
#> 
#>     findMatches
#> The following objects are masked from 'package:base':
#> 
#>     expand.grid, I, unname
#> Loading required package: GenomicRanges
#> Loading required package: Seqinfo
#> Loading required package: dplyr
#> 
#> Attaching package: 'dplyr'
#> The following objects are masked from 'package:GenomicRanges':
#> 
#>     intersect, setdiff, union
#> The following object is masked from 'package:Seqinfo':
#> 
#>     intersect
#> The following objects are masked from 'package:IRanges':
#> 
#>     collapse, desc, intersect, setdiff, slice, union
#> The following objects are masked from 'package:S4Vectors':
#> 
#>     first, intersect, rename, setdiff, setequal, union
#> The following objects are masked from 'package:BiocGenerics':
#> 
#>     combine, intersect, setdiff, setequal, union
#> The following object is masked from 'package:generics':
#> 
#>     explain
#> The following objects are masked from 'package:stats':
#> 
#>     filter, lag
#> The following objects are masked from 'package:base':
#> 
#>     intersect, setdiff, setequal, union
#> 
#> Attaching package: 'plyranges'
#> The following objects are masked from 'package:dplyr':
#> 
#>     between, n, n_distinct

vcf <- system.file("extdata", "dragen-multisample.g.vcf", package = "methylVCF")
site <- GenomicRanges::GRanges("chr21:13204474-13204475")

read_methyl_vcf(vcf, site)
#> GRanges object with 2 ranges and 22 metadata columns:
#>       seqnames    ranges strand |     context modification       scope
#>          <Rle> <IRanges>  <Rle> | <character>  <character> <character>
#>   [1]    chr21  13204474      * |          CG          5mC      pooled
#>   [2]    chr21  13204474      * |          CG          5mC      pooled
#>        fraction informative_depth modified_depth allele_index haplotype
#>       <numeric>         <integer>      <integer>    <integer> <integer>
#>   [1]    0.2381                21           <NA>            0      <NA>
#>   [2]    0.0000                 0           <NA>            0      <NA>
#>       motif_origin value_index allele_offset      coverage_status      sample
#>        <character>   <integer>     <integer>          <character> <character>
#>   [1]    reference           1             3             observed    sample_a
#>   [2]    reference           1             3 no_informative_depth    sample_b
#>          genotype   phase_set      allele record_start record_end         ref
#>       <character> <character> <character>    <integer>  <integer> <character>
#>   [1]         0/0        <NA>        <NA>     13204471   13204512           A
#>   [2]         0/0        <NA>        <NA>     13204471   13204512           A
#>               alt      filter       methylation_mask
#>       <character> <character>            <character>
#>   [1]   <NON_REF>        PASS ...Z..................
#>   [2]   <NON_REF>        PASS ...Z..................
#>   -------
#>   seqinfo: 1 sequence from an unspecified genome
```

Use `plyranges::join_overlap_inner()` to annotate calls with genomic
features. For aligned reference measurements, pass the original ranges
to `as_methyl_experiment()`. The experiment keeps reported values and
coverage-backed fractions in separate assays.

## Articles

- **Explore methylation in a region** with `vignette("methylVCF")`.
- **Inspect and read your own DRAGEN or Rastair files** with
  `inspect_methyl_vcf()` and `vignette("input-vcf")`.
- **Follow a real methylation VCF from regional query to plot** with
  `vignette("regional-profile")`.

## Community

- [Report a
  bug](https://github.com/xec-cm/methylVCF/issues/new?template=bug-report.md).
  Include the caller version and a small reproducible genomic query.
- [Suggest a
  feature](https://github.com/xec-cm/methylVCF/issues/new?template=feature_request.md).
  Describe the input and what you want to obtain from it.
- [Contribute to methylVCF](.github/CONTRIBUTING.md). See how to work on
  the package and run the checks locally.
