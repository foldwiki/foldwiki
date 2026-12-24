#!/usr/bin/env bash
# Same fold, but Claude may only touch files through the filesystem connector (MCP), and the document is given in the chat.
# usage: connector.sh WORKDIR [MODEL]
set -u
here=$(cd "$(dirname "$0")" && pwd); W=$1; M=${2:-sonnet}; rm -rf "$W"; mkdir -p "$W/mcp" "$W/cwd"; cp -a "$here/student-vault" "$W/vault"; rm "$W/vault/Inbox/"*; cp -a "$W/vault" "$W/orig"
docker run --rm -u $(id -u) -e HOME=/m -v "$W/mcp:/m" node:24-slim sh -c 'cd /m && npm i --silent @modelcontextprotocol/server-filesystem@2.5.0' >/dev/null 2>&1
cat > "$W/mcp.json" <<X
{"mcpServers":{"filesystem":{"command":"docker","args":["run","-i","--rm","-u","$(id -u)","-v","$W/mcp:/m:ro","-v","$W/vault:/My Notes","node:24-slim","node","/m/node_modules/@modelcontextprotocol/server-filesystem/dist/index.js","/My Notes"]}}}
X
cd "$W/cwd"; ask() { claude -p "$@" --model $M --plugin-dir "$here/../plugin" --setting-sources project --strict-mcp-config --mcp-config "$W/mcp.json" --tools "Skill" --allowedTools "Skill,mcp__filesystem" </dev/null; }
ask "Here is my lecture handout, 'lecture 4 drought.pdf'. Break it into notes in my notes folder (use the filesystem connector). $(sed 's/<style>.*<\/style>//; s/<[^>]*>/ /g' "$here/lecture.html")" > ../1.txt 2>&1
diff -r "$W/orig" "$W/vault" >/dev/null && echo "ok plan first" || echo "FAIL wrote before a yes"
ask -c "yes to all" > ../2.txt 2>&1
[ $(ls "$W/vault/Notes" | wc -l) -ge 4 ] && echo "ok notes written through the connector" || echo "FAIL notes"
find "$W/vault" -name receipt.md | grep -q . && echo "ok receipt" || echo "FAIL receipt"
grep -q "lab drawing" "$W/vault/Notes/Stomata.md" && echo "ok own words kept" || echo "FAIL own words"
