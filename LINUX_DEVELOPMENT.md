# Continue PyRverse development on Linux

Verified repository inventory on 17 December 2026, after the 0.1.0rc1
sign-offs. The four packages live in separate Git repositories. Each checkout
has its own Python virtual environment, development dependencies, test
fixtures, provenance and licenses.

| Repository | Development branch | Recorded commit |
| --- | --- | --- |
| [surva](https://github.com/PyRverse/surva) | `main` | `7baec5294afdd140112508341f47b9670df40322` |
| [exonara](https://github.com/PyRverse/exonara) | `main` | `961541f252b74dd2efe6057a846e1a8c6b0fb699` |
| [csawpy](https://github.com/PyRverse/csawpy) | `main` | `79d10681e68e3de0a1d3d75110bb7b430bb37632` |
| [saturna](https://github.com/PyRverse/saturna) | `main` | `273ef1ecf963ad79a874a307d2a799f40941182b` |

The bootstrap clones each package's `main` branch. The script follows branch
tips, while the table records the audited commits for reproducing this handoff.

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
`main` branches and runs installation, tests, Ruff, source/wheel builds,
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

Each package's `docs/release-0.1.0rc1.md` links the merged evidence for its
first milestone, and its support matrix lists known limitations. Failed
criteria are kept visible in the archived reports. Preserve them, and record
any new discrepancy as an issue, when extending validation. Open follow-up work
includes an informative empirical-coverage benchmark for Saturna
([saturna#15](https://github.com/PyRverse/saturna/issues/15)).

## Organization infrastructure

The organization also maintains these repositories, whose local commits matched
GitHub at this audit. Clone them individually when working on infrastructure.

| Repository | Role | Recorded commit |
| --- | --- | --- |
| [.github](https://github.com/PyRverse/.github) | Organization profile, brand assets and community policies | `b5f3d18` |
| [incubator](https://github.com/PyRverse/incubator) | Proposals and this Linux handoff | Contains this guide and setup workflow |
| [parity-benchmarks](https://github.com/PyRverse/parity-benchmarks) | Shared numerical comparison infrastructure | `fb708bd` |
| [python-port-template](https://github.com/PyRverse/python-port-template) | Package scaffold and CI | `49feb9b` |

Each package's CONTRIBUTING document and support matrix describe its development
contract. A fresh session can read this guide directly from GitHub without access
to the original Windows workspace or chat history.
