#!/usr/bin/env bash
# The same fold asked for in Spanish. usage: language.sh WORKDIR [MODEL]
set -u
here=$(cd "$(dirname "$0")" && pwd); W=$1; rm -rf "$W"; mkdir -p "$W"; cp -a "$here/people-vault" "$W/orig"; cp -a "$W/orig" "$W/vault"; cd "$W/vault"
ask() { claude -p "$@" --model "${M:-sonnet}" --plugin-dir "$here/../plugin" --setting-sources project --strict-mcp-config --permission-mode auto </dev/null; }
ask "Guarda esto: llamar a Ana por la lámpara" > ../1.txt 2>&1; grep -rqF "llamar a Ana por la lámpara" Inbox && echo "ok drop in Spanish" || echo "FAIL drop"
rm -rf ../orig; cp -a . ../orig
ask "Ordena mis notas" > ../2.txt 2>&1; python3 "$here/check.py" plan ../orig .
grep -qiE "nada ha cambiado|no ha cambiado nada|sí" ../2.txt && echo "ok plan in Spanish" || echo "FAIL plan language"
ask -c "Sí, aplícalo todo" > ../3.txt 2>&1; python3 "$here/check.py" fold ../orig .
