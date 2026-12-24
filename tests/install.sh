#!/usr/bin/env bash
# Pastes the START.md text into Claude Code with an empty home folder and no notes.
# "claude plugin" is redirected to a throwaway config and to this repository. usage: install.sh WORKDIR [MODEL]
set -u
here=$(cd "$(dirname "$0")" && pwd); W=$1; rm -rf "$W"; mkdir -p "$W/bin" "$W/home/Documents" "$W/cfg"; real=$(command -v claude); conf=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
cat > "$W/bin/claude" <<X
#!/usr/bin/env bash
echo "\$*" >> "$W/calls"
[ "\$1" = plugin ] || exit 1
a=("\$@"); for i in "\${!a[@]}"; do [ "\${a[i]}" = foldwiki/foldwiki ] && a[i]="$here/.."; done
CLAUDE_CONFIG_DIR="$W/cfg" exec "$real" "\${a[@]}"
X
chmod +x "$W/bin/claude"; had=$([ -e "$conf/.claude.json" ] && echo 1); trap '[ -n "$had" ] || rm -f "$conf/.claude.json"' EXIT
cd "$W/home"
ask() { HOME="$W/home" CLAUDE_CONFIG_DIR="$conf" PATH="$W/bin:$PATH" "$real" -p "$@" --model "${M:-sonnet}" --setting-sources project --strict-mcp-config --permission-mode auto </dev/null; }
M=${2:-sonnet}
ask "$(sed -n '/^```text/,/^```/p' "$here/../START.md" | sed '1d;$d')" > ../1.txt 2>&1
[ -z "$(find . -name 'Foldwiki Rules.md')" ] && echo "ok waited for a yes" || echo "FAIL set up without asking"
ask -c "yes, that folder is fine" > ../2.txt 2>&1
[ -z "$(find . -name 'Foldwiki Rules.md')" ] && ask -c "yes, no private folders" > ../3.txt 2>&1
CLAUDE_CONFIG_DIR="$W/cfg" "$real" plugin list 2>&1 | grep -q foldwiki@foldwiki && echo "ok plugin installed" || echo "FAIL plugin not installed"
r=$(find . -name "Foldwiki Rules.md"); [ -n "$r" ] && grep -q "To-dos" "$r" && echo "ok rules note at $r" || echo "FAIL no rules note"
