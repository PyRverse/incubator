# Proposed synthetic exon counts

These invented inputs contain no biological observations and have not been
validated against R. Read bins down the rows and samples across the columns.
Keep the displayed order. The first two columns map each bin to its gene.

| Bin | Gene | S1 | S2 | S3 | S4 |
| --- | --- | ---: | ---: | ---: | ---: |
| A1 | A | 3 | 4 | 6 | 8 |
| A2 | A | 9 | 12 | 18 | 24 |
| B1 | B | 4 | 4 | 12 | 12 |
| B2 | B | 12 | 12 | 4 | 4 |

| Sample | S1 | S2 | S3 | S4 |
| --- | --- | --- | --- | --- |
| Condition | X | X | Y | Y |

## Check the totals and shares

Each share divides one bin count by its gene total in the same sample.

| Gene | Sample | Total | First bin | Second bin |
| --- | --- | --- | --- | --- |
| A | S1 | 3 + 9 = 12 | 3/12 = 25% | 9/12 = 75% |
| A | S2 | 4 + 12 = 16 | 4/16 = 25% | 12/16 = 75% |
| A | S3 | 6 + 18 = 24 | 6/24 = 25% | 18/24 = 75% |
| A | S4 | 8 + 24 = 32 | 8/32 = 25% | 24/32 = 75% |
| B | S1, S2 | 4 + 12 = 16 | 4/16 = 25% | 12/16 = 75% |
| B | S3, S4 | 12 + 4 = 16 | 12/16 = 75% | 4/16 = 25% |

Gene A preserves both shares as its totals double from X to Y in column
order. Gene B keeps a total of 16 while its shares swap. These arithmetic
checks imply no expected p-values or guaranteed statistical decisions.

For a later reference run, follow the [DEXSeq 1.58.0 vignette, section 3.1](https://bioconductor.org/packages/3.23/bioc/vignettes/DEXSeq/inst/doc/DEXSeq.html#loading-and-inspecting-the-example-data).
For each bin and sample, use its count for `this` and sum all remaining
bins in that gene for `others`. Here only one bin remains. For A1 in S1
the pair is (3, 9), and for A2 in S1 it is (9, 3).
