# Continue PyRverse development on Linux

Verified repository inventory on 29 November 2026. The four packages live in
separate Git repositories. Each checkout has its own Python virtual environment,
development dependencies, test fixtures, provenance and licenses.

| Repository | Development branch | Recorded commit |
| --- | --- | --- |
| [surva](https://github.com/PyRverse/surva) | `main` | `e56f298ff0ca9d5f90df4cf371ad34bd05e1a1e3` |
| [exonara](https://github.com/PyRverse/exonara) | `main` | `334458300bcde71041d75daac4653fe35c11710f` |
| [csawpy](https://github.com/PyRverse/csawpy) | `main` | `fc60be1057ee9af1b7adc0d29f186fb5c9c8fbb4` |
| [saturna](https://github.com/PyRverse/saturna) | `realdata-pasilla-benchmark` | `96a7ed268c6c0eeb481333610a1eb52482260da3` |

Saturna's latest work includes the pasilla real-data benchmark in open
[PR #1](https://github.com/PyRverse/saturna/pull/1). Its default `main` branch is
still `6303e2458ba4306c04b526002e7b5727d02d6108`. The bootstrap explicitly clones
the development branch so the benchmark is available immediately. Review branch
selection again after that PR is merged. The script follows branch tips, while
the table records the audited commits for reproducing this handoff.

## Set up a server

Use Git, Bash, Python 3.11 or newer, Python's venv module and internet access to
GitHub and PyPI. Ubuntu/Debian installations using their default Python can
install prerequisites with `sudo apt-get install git python3 python3-venv`.
Check `python3 --version`. On systems whose default Python is older than 3.11,
select an installed newer interpreter using `PYTHON=python3.11` below.

```bash
git clone https://github.com/PyRverse/incubator.git pyrverse-incubator
cd pyrverse-incubator
bash scripts/bootstrap-linux.sh "$HOME/pyrverse-dev"
```

Choose a destination that does not already exist. The script clones all four
development branches and runs installation, tests, Ruff, source/wheel builds,
examples, and comparisons with committed R outputs. It prints each verified
commit. GitHub's [Linux development setup workflow](https://github.com/PyRverse/incubator/actions/workflows/linux-handoff.yml)
executes this same path on Ubuntu with Python 3.11 and 3.13.

To choose an interpreter explicitly:

```bash
PYTHON=python3.11 bash scripts/bootstrap-linux.sh "$HOME/pyrverse-dev"
```

Continue inside the desired package with its environment activated:

```bash
cd "$HOME/pyrverse-dev/saturna"
source .venv/bin/activate
git status
python -m pytest
python benchmarks/pasilla/compare.py --output reports/latest/pasilla
```

Generated comparison reports can change recorded runtime metadata. Inspect
`git diff` before committing. For subsequent sessions, fetch and inspect incoming
changes before updating the checkout. Public cloning uses HTTPS. Pushing work
requires GitHub authentication with access to the repository.

## Reference evidence and the next development task

Python tests and comparisons consume committed inputs and genuine R outputs.
R is needed when regenerating upstream reference results. Follow each package's
reference instructions for the exact R and Bioconductor versions. The local
Windows R library and virtual environment are machine-specific installations;
create their Linux equivalents using those instructions when regeneration is
needed. The pasilla comparison can run entirely from its committed files.

Start Saturna work by reading `docs/support.md`, `docs/provenance.md`,
`docs/realdata.md`, `reports/validated/pasilla.md`, and
`benchmarks/pasilla/README.md` on the development branch.

The pasilla benchmark's regression gate passes. Its original empirical-p-value
tolerance criterion failed for 364 of 10,003 transcripts, with the optimizer
difference documented in the report. It also excludes 52 uninformative genes
and produces zero empirical discoveries. The next validation milestone is a
larger independent bulk dataset that exercises empirical discoveries near an
FDR threshold. Preserve the original failed criterion and discrepancy evidence
when extending validation.

## Organization infrastructure

The organization also maintains these repositories, whose local commits matched
GitHub at this audit. Clone them individually when working on infrastructure.

| Repository | Role | Recorded commit |
| --- | --- | --- |
| [.github](https://github.com/PyRverse/.github) | Organization profile, brand assets and community policies | `0e09067` |
| [incubator](https://github.com/PyRverse/incubator) | Proposals and this Linux handoff | Contains this guide and setup workflow |
| [parity-benchmarks](https://github.com/PyRverse/parity-benchmarks) | Shared numerical comparison infrastructure | `65061d2` |
| [python-port-template](https://github.com/PyRverse/python-port-template) | Package scaffold and CI | `8ec6163` |

Each package's CONTRIBUTING document and support matrix describe its development
contract. A fresh session can read this guide directly from GitHub without access
to the original Windows workspace or chat history.
