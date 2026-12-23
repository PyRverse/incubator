# csaw: differential binding with genomic windows

Status: **Research release candidate available**

Evidence reviewed: **2026-10-22**

Implementation: **[csawpy 0.1.0rc2](https://github.com/PyRverse/csawpy)**.

The release candidate covers prepared fragment and window counts, normalization, edgeR legacy QL tests with `robust=FALSE` and `abundance.trend=FALSE`, and region aggregation. The development version reads BAM files and adds csaw's background filter, loess offsets, edgeR's current robust QL test and full region tables. The checks against R are listed in the [validation evidence](https://github.com/PyRverse/csawpy/blob/main/docs/validation.md); they do not establish general equivalence or production readiness.

**csaw** detects differential binding in ChIP-seq using sliding windows, with normalization and region-level statistical error control. The [official package](https://bioconductor.org/packages/release/bioc/html/csaw.html), [csaw Book](https://bioconductor.org/books/release/csawBook/), and [method paper](https://pmc.ncbi.nlm.nih.gov/articles/PMC4797262/) describe a workflow spanning read counts, statistical tests, and consolidated genomic regions.

A native Python workflow could integrate genomic interval processing and statistical modeling without an R runtime. Its scientific value depends on retaining replicate-aware inference and the correct unit of false-discovery control, rather than merely reproducing a window counter.

Python already supplies relevant components. [pysam](https://pysam.readthedocs.io/en/latest/api.html) reads alignment data; [InMoose](https://github.com/epigenelabs/inmoose) provides edgeR-derived statistics; [MACS3 bdgdiff](https://macs3-project.github.io/MACS/docs/bdgdiff.html) offers a different differential peak workflow. These are component or alternative-method comparisons, not evidence of csaw equivalence.

Local and control filters, weighted region tests, strand-aware merging, annotation and CRAM files are not covered.

Next: extend independent region-level calibration and biological validation. The broader plan below includes work beyond current coverage; no performance claim is made.

[Feasibility](feasibility.md) · [Validation plan](validation-plan.md) · [Upstream evidence](upstream.md)
