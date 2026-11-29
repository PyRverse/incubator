#!/usr/bin/env bash
# Clone the current development branches and verify independent Python environments.
set -euo pipefail

destination=${1:-"$PWD/pyrverse-dev"}
python_command=${PYTHON:-python3}

command -v git >/dev/null
"$python_command" -c 'import sys; assert sys.version_info >= (3, 11), "Python 3.11+ is required"'
if [[ -e "$destination" ]]; then
    printf 'Choose a new destination directory: %s already exists\n' "$destination" >&2
    exit 1
fi
mkdir -p "$destination"
destination=$(cd "$destination" && pwd)

for package in surva exonara csawpy saturna; do
    branch=main
    if [[ "$package" == saturna ]]; then
        branch=realdata-pasilla-benchmark
    fi
    git clone --branch "$branch" "https://github.com/PyRverse/$package.git" "$destination/$package"
    (
        cd "$destination/$package"
        "$python_command" -m venv .venv
        .venv/bin/python -m pip install --upgrade pip
        .venv/bin/python -m pip install -e '.[dev]'
        .venv/bin/python -m pytest -q
        .venv/bin/python -m ruff check .
        .venv/bin/python -m build
        case "$package" in
            surva)
                .venv/bin/python examples/quickstart.py
                .venv/bin/python reference/measure.py
                ;;
            exonara)
                .venv/bin/python examples/quickstart.py
                .venv/bin/python reference/compare.py
                ;;
            csawpy)
                .venv/bin/python examples/quickstart.py
                .venv/bin/python reference/compare.py
                ;;
            saturna)
                .venv/bin/python examples/bulk_dtu.py
                .venv/bin/python scripts/parity_report.py --output reports/latest
                .venv/bin/python benchmarks/pasilla/compare.py --output reports/latest/pasilla
                ;;
        esac
        printf 'VERIFIED %s %s\n' "$package" "$(git rev-parse HEAD)"
    )
done
printf 'Development checkouts are ready in %s\n' "$destination"
