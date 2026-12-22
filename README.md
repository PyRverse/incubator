# PyRverse incubator

**The R ecosystem, reimagined for Python.**

Explore, evaluate, and incubate native Python implementations of established scientific methods.

This is the entry point for method proposals. We investigate scientific value, existing implementations, licensing, and validation before committing to a new package. Contributing benchmarks or improvements to an existing Python project can be the best outcome.

To continue package development on another machine, use the [Linux development guide](LINUX_DEVELOPMENT.md). Its bootstrap clones each package's `main` branch and verifies installation, tests, examples, reference comparisons and builds in separate environments.

## Research release candidates

Four bounded **0.1.0rc2 research release candidates** were released on 2026-12-22. Each was checked against pinned R/Bioconductor references on synthetic designs and one public real dataset, with failed criteria kept visible and documented as known limitations. Surva, Exonara and csawpy are on PyPI. Saturna is tagged, and its PyPI upload is pending. The evidence does not establish general scientific equivalence, production readiness or upstream endorsement. The maintainer signed off each release; no independent reviewer approved it.

```sh
python -m pip install surva==0.1.0rc2
python -m pip install exonara==0.1.0rc2
python -m pip install csawpy==0.1.0rc2
```

pip skips release candidates unless you name the version. Until Saturna is on PyPI, install it from the tag:

```sh
python -m pip install "git+https://github.com/PyRverse/saturna@v0.1.0rc2"
```

| Proposal | Implementation | Tested scope | Release evidence |
| --- | --- | --- | --- |
| [sva](proposals/sva/) | [surva](https://github.com/PyRverse/surva) | Iterative reweighted and supervised SVA, svaseq, and Buja–Eyuboglu dimension estimation; no ComBat | [PyPI](https://pypi.org/project/surva/0.1.0rc2/) · [0.1.0rc2](https://github.com/PyRverse/surva/blob/main/docs/release-0.1.0rc2.md) · [limitations](https://github.com/PyRverse/surva/blob/main/docs/support.md#known-limitations) |
| [DEXSeq](proposals/dexseq/) | [exonara](https://github.com/PyRverse/exonara) | Two-condition exon-usage inference with `fitType="mean"` | [PyPI](https://pypi.org/project/exonara/0.1.0rc2/) · [0.1.0rc2](https://github.com/PyRverse/exonara/blob/main/docs/release-0.1.0rc2.md) · [limitations](https://github.com/PyRverse/exonara/blob/main/docs/support-matrix.md#known-limitations) |
| [csaw](proposals/csaw/) | [csawpy](https://github.com/PyRverse/csawpy) | Window counts, normalization, legacy nonrobust QL tests without an abundance trend, and region aggregation | [PyPI](https://pypi.org/project/csawpy/0.1.0rc2/) · [0.1.0rc2](https://github.com/PyRverse/csawpy/blob/main/docs/release-0.1.0rc2.md) · [limitations](https://github.com/PyRverse/csawpy/blob/main/docs/support.md#known-limitations) |
| [satuRn](proposals/saturn/) | [saturna](https://github.com/PyRverse/saturna) | Independent bulk DTU fitting, moderation, and empirical-null correction | [0.1.0rc2](https://github.com/PyRverse/saturna/blob/main/docs/release-0.1.0rc2.md) · [limitations](https://github.com/PyRverse/saturna/blob/main/docs/support.md#known-limitations) |

### Numerical reliability milestone

The second milestone traced the differences that survived those comparisons. It ran from 2026-12-17 to 2026-12-21. The investigations changed no package runtime, tolerance or archived result. They confirmed one defect, in csawpy, which was then fixed separately. The original failing reports are kept.

| Package | What causes the differences | Effect on calls | Evidence |
| --- | --- | --- | --- |
| saturna | The fitted scale of the empirical null. The satuRn and Python optimizers stop at slightly different values. | None. On GTEx heart, 22 and 27 adjusted values fell just below and above 0.05, with the same 270 empirical calls. 4,379 values missed the numerical budget. | [Sensitivity](https://github.com/PyRverse/saturna/pull/23) · [GTEx heart](https://github.com/PyRverse/saturna/pull/25) |
| exonara | A rounding-dependent choice between a search result and a grid value (simulations), and a stopping limit (the two largest Pasilla failures). Three small Pasilla failures remain unexplained. | None | [Search trace](https://github.com/PyRverse/exonara/blob/main/reference/search/README.md) |
| surva | Rounding of an exactly tied feature when its p-value is the most extreme. One perturbed input added a third failure. | Not assessed for the new inputs. Error rates matched in the original study. | [Tie study](https://github.com/PyRverse/surva/blob/main/docs/ties.md) |
| csawpy | An unstable determinant for windows with an empty group. **This was a defect in csawpy**, fixed in [csawpy#18](https://github.com/PyRverse/csawpy/pull/18). NF-YA now passes its original budgets. Some covariate and batch designs with empty groups still miss them. | None on NF-YA, where neither tool made a call | [Dispersion trace](https://github.com/PyRverse/csawpy/blob/main/reference/common/README.md) · [Fix](https://github.com/PyRverse/csawpy/blob/main/reference/determinant/README.md) |

The parity-benchmarks repository can now [report numerical failures and changed calls separately](https://github.com/PyRverse/parity-benchmarks/blob/main/docs/validation.md#adjusted-probabilities-and-decisions). No package uses it yet. It is on PyPI as [pyrverse-parity 0.1.0rc1](https://pypi.org/project/pyrverse-parity/0.1.0rc1/).

Remaining limits:

- All comparisons that ran R were made on Linux x86-64. The package tests also pass on macOS and Windows, but several of these differences depend on rounding and can vary by platform.
- Agreement with the reference does not show that error rates are controlled.
- Surva 0.1.0rc2 adopted the change its tie study recommended, which resolves one of the two original failures. The candidate change for exonara has not been adopted.
- The maintainer reviewed and merged this work. No independent reviewer approved it.

Stable releases and wider method coverage require separate decisions.

The proposal records retain the initial alternatives reviews and broader validation plans; the implementation documents define current coverage. The `saturn` directory is a URL-friendly slug. The upstream package is spelled **satuRn**.

## Propose a method

1. Read [CONTRIBUTING.md](CONTRIBUTING.md) and check existing proposals and issues.
2. Open a proposal issue with the scientific use case and links to upstream documentation.
3. Copy [the proposal template](templates/proposal/) into `proposals/<slug>/` and complete its four documents.
4. Review the evidence with maintainers and domain reviewers. Record unresolved questions rather than filling gaps with claims.

Statisticians, researchers, original package authors, Python developers, and documentation contributors are welcome. Use [Discussions](https://github.com/PyRverse/incubator/discussions) for ideas and questions, and issues for concrete proposals or evidence corrections. Useful first contributions include verifying one alternative's feature coverage, defining one edge-case fixture, or improving a source citation.

## From proposal to package

**Proposed → Evaluating → Ready for implementation → Graduated**

A proposal can also be deferred, declined, or redirected to an existing project. A maintainer records the decision and rationale in its README. Graduation requires a bounded scientific specification, an alternatives review, a recorded license decision, reproducible reference fixtures, and someone willing to maintain the implementation. The implementation then receives its own repository; this proposal keeps a link and decision history.

The [parity-benchmarks](https://github.com/PyRverse/parity-benchmarks) and [python-port-template](https://github.com/PyRverse/python-port-template) repositories provide shared infrastructure. Passing a generic array comparison does not establish statistical validity.

## Evidence and licensing

The initial review was performed on **2026-10-22**. Each proposal links to primary documentation, identifies known Python overlap, and separates observations from suggested work. Release URLs can change; a future reference run must pin exact package versions and save environment metadata.

Original repository text and templates use the [MIT License](LICENSE). This does **not** determine the license of a future port, grant rights to upstream code or datasets, or relicense linked material. See [PROVENANCE.md](PROVENANCE.md).

PyRverse is an independent community effort. Method names belong to their respective authors; inclusion here does not imply affiliation or endorsement.
