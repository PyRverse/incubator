# Feasibility: sva

## Existing implementations

The 2026-10-22 review searched "Python surrogate variable analysis SVA implementations" and "pycombat inmoose combat seq sva", then inspected primary documentation.

| Project | Documented overlap | Review still needed |
| --- | --- | --- |
| [Scanpy ComBat](https://scanpy.readthedocs.io/en/latest/api/generated/scanpy.pp.combat.html) | ComBat with covariate adjustment and AnnData integration | Option-by-option and version-specific reference comparisons |
| [InMoose](https://github.com/epigenelabs/inmoose) | `pycombat_norm` and `pycombat_seq` | Supported options, edge cases, tests, and potential collaboration |

These sources establish substantial existing batch-correction functionality. They do not establish full coverage of every sva function. No claim of a missing whole-package capability follows from this audit.

## ComBat interfaces

Reviewed 2026-12-20 against [Scanpy 1.11.5, `scanpy.pp.combat`](https://github.com/scverse/scanpy/blob/cf8b46dea735c35a629abfaa2e1bab9047281e34/src/scanpy/preprocessing/_combat.py)
and [sva 3.60.0, `ComBat`](https://github.com/bioc/sva/blob/87a4798db8134fd0952a516489dd555545a92d36/man/ComBat.Rd).
This comparison covers known-batch adjustment only. Surrogate-variable estimation and ComBat-seq are outside its scope.

| Feature | Scanpy | R sva |
| --- | --- | --- |
| Input | `AnnData.X`, observations × features | `dat`, cleaned and normalized probes × samples matrix |
| Batch labels | `key` names a categorical `adata.obs` column (default `batch`) | `batch` supplies the batch label for each sample |
| Biological covariates | `covariates` names columns in `adata.obs`, such as condition | `mod` supplies a model matrix for the outcome and other non-batch covariates |
| Result | By default replaces `adata.X` and returns `None`. With `inplace=False`, returns a corrected NumPy array in observation × feature order. | Returns a corrected probes × samples matrix |

Both interfaces document adjustment for biological covariates. The sva manual explicitly limits the input to one batch variable, which can have multiple levels. These sources leave open whether the same categorical covariate labels produce identical design coding across tools. Numerical agreement has not been assessed.

## Proposed work

Start with a function inventory and executable fixtures, not a package-wide translation. If a distinct gap remains, scope one surrogate-variable estimator with explicit full/null design matrices and a fixed requested dimension before adding automated dimension estimation.

Anticipated numerical risks are rank decisions, singular-value degeneracy, iterative weighting, convergence thresholds, and random resampling. An estimated subspace can agree while individual basis vectors differ by sign or rotation. Biological and batch effects can be confounded; matching a reference cannot make an unidentifiable design informative. The [upstream vignette](https://bioconductor.org/packages/release/bioc/vignettes/sva/inst/doc/sva.pdf) is the starting scientific specification.

Effort is **moderate to high**, provisionally: an alternatives audit and fixtures are bounded tasks; validating latent-variable estimation requires statistical review and simulation work. No delivery date or maintainer commitment exists.

The upstream declaration is **Artistic-2.0**. Choose any implementation license only after reviewing reused source, notices, and dependencies; see [upstream.md](upstream.md). Proceed only if an unmet use case, reviewer, and maintained implementation path are identified.
