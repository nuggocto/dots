#!/usr/bin/env bash
# Run from any directory. No package installation or desktop session required.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
export PYTHONDONTWRITEBYTECODE=1

python3 scripts/check-public.py
gitleaks dir --redact --no-banner .
python3 scripts/update-manifest.py
./restore.sh --verify

ruff check --no-cache scripts tests home/.config/hypr/scripts/*.py
ruff format --check --no-cache scripts tests home/.config/hypr/scripts/*.py
python3 -m unittest discover -s tests

shellcheck dots restore.sh scripts/check.sh home/.local/share/helium-fonts/apply.sh
for file in home/.local/bin/* home/.config/hypr/scripts/*; do
  [[ -f $file && ! -L $file ]] || continue
  read -r first_line < "$file"
  case "$first_line" in
    '#!'*sh) shellcheck "$file" ;;
  esac
done

find home/.config -type f -name '*.fish' -print0 | xargs -0 -n1 fish --no-config -n
find home/.config templates -type f -name '*.lua' -print0 | xargs -0 -n1 luac -p
