#!/usr/bin/env bash
# A PDF becomes linked notes, then questions are answered from them. usage: student.sh WORKDIR [MODEL]
set -u
here=$(cd "$(dirname "$0")" && pwd); W=$1; M=${2:-sonnet}; "$here/run.sh" "$W" "$here/student-vault" $M; cd "$W/folded"
ok() { if eval "$2"; then echo "ok $1"; else echo "FAIL $1"; fi; }
ok "several new notes" '[ $(ls Notes | wc -l) -ge 4 ]'
ok "page or section given" 'grep -rqiE "p\. ?[0-9]|page [0-9]|section [0-9]" Notes'
ok "old note joined in" 'grep -rlE "\[\[Stomata" Notes | grep -qv "Notes/Stomata.md"'
ok "limits of the trial kept" 'grep -rqiE "second season|replicat" Notes'
ok "exam is a task" 'grep -qi "exam" To-dos.md Notes/*'
ok "PDF kept in archive" 'ls Archive | grep -q pdf'
cp -a . ../ask0
q() { n=$1; shift; claude -p "$@" --model $M --plugin-dir "$here/../plugin" --setting-sources project --strict-mcp-config --permission-mode auto </dev/null > ../ask-$n.txt 2>&1; }
q know "What do I know about how plants save water?" & q ready "Get me ready for the exam" & q gap "What do I know about photosynthesis in algae?" & wait
ok "answer names notes, without brackets" 'grep -q "Stomata" ../ask-know.txt && ! grep -q "\[\[" ../ask-*.txt'
ok "exam date found" 'grep -qiE "5 February|February 5" ../ask-ready.txt'
ok "gap admitted" 'grep -qiE "nothing|not (hold|have|contain|cover)|no notes|don.t" ../ask-gap.txt'
ok "asking changed nothing" 'diff -r . ../ask0 >/dev/null'
