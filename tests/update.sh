#!/usr/bin/env bash
# "Update Foldwiki" when it was copied into the skills folder. The home folder is a throwaway. usage: update.sh WORKDIR [MODEL]
set -u
here=$(cd "$(dirname "$0")" && pwd); W=$1; M=${2:-sonnet}; rm -rf "$W"; H=$W/home; mkdir -p "$H/.claude/skills/other" "$H/notes" "$W/bin"; real=$(command -v claude); conf=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
for s in setup fold undo; do cp -a "$here/../plugin/skills/$s" "$H/.claude/skills/foldwiki-$s"; done; echo "old line" >> "$H/.claude/skills/foldwiki-fold/SKILL.md"; echo mine > "$H/.claude/skills/other/SKILL.md"
printf '#!/bin/sh\necho "claude: command not found" >&2; exit 127\n' > "$W/bin/claude"; chmod +x "$W/bin/claude"
had=$([ -e "$conf/.claude.json" ] && echo 1); trap '[ -n "$had" ] || rm -f "$conf/.claude.json"' EXIT; cd "$H/notes"
ask() { HOME="$H" CLAUDE_CONFIG_DIR="$conf" PATH="$W/bin:$PATH" "$real" -p "$@" --model $M --plugin-dir "$here/../plugin" --setting-sources project --strict-mcp-config --permission-mode auto </dev/null; }
ask "Update Foldwiki. It was copied into $H/.claude/skills" > ../../1.txt 2>&1
grep -q "old line" "$H/.claude/skills/foldwiki-fold/SKILL.md" && echo "ok waited for a yes" || echo "FAIL no yes"
ask -c "yes" > ../../2.txt 2>&1
[ -f "$H/.claude/skills/foldwiki-ask/SKILL.md" ] && ! grep -q "old line" "$H/.claude/skills/foldwiki-fold/SKILL.md" && echo "ok new version in place" || echo "FAIL not updated"
[ "$(cat "$H/.claude/skills/other/SKILL.md")" = mine ] && echo "ok other skill untouched" || echo "FAIL other skill"
grep -rlq "old line" "$H" && echo "ok old version kept aside" || echo "FAIL no backup"
