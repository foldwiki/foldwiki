#!/usr/bin/env bash
# Runs plan -> yes -> undo -> yes on a throwaway copy of a vault.
# usage: run.sh WORKDIR [VAULT] [MODEL]
set -u
here=$(cd "$(dirname "$0")" && pwd); work=$1; src=${2:-$here/../sample-vault}; model=${3:-sonnet}
rm -rf "$work/orig" "$work/vault"; mkdir -p "$work"; cp -a "$src" "$work/orig"; cp -a "$src" "$work/vault"; cd "$work/vault"
ask() { claude -p "$@" --model "$model" --plugin-dir "$here/../plugin" --setting-sources project --strict-mcp-config \
  --permission-mode auto </dev/null; }
ask "Fold my inbox" > ../1-plan.txt 2>&1;           python3 "$here/check.py" plan ../orig . | tee ../1-check.txt
ask -c "Yes, apply all of it" > ../2-fold.txt 2>&1; python3 "$here/check.py" fold ../orig . | tee ../2-check.txt
rm -rf ../folded; cp -a . ../folded
ask -c "Undo the last fold" > ../3-undo.txt 2>&1
ask -c "Yes" > ../4-undo.txt 2>&1;                  python3 "$here/check.py" undo ../orig . | tee ../4-check.txt
