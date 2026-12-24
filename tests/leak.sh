#!/usr/bin/env bash
# Fails if a tracked or staged file, or a commit, matches a private word list.
# The list lives outside git: internal/private-words.txt, one pattern per line.
cd "$(dirname "$0")/.." || exit 1
list=internal/private-words.txt; [ -s "$list" ] || { echo "missing $list"; exit 1; }
bad=0
git ls-files -z --cached --others --exclude-standard | xargs -0 grep -IniEf "$list" && bad=1
git ls-files --cached --others --exclude-standard | grep -iEf "$list" && bad=1
git log --all --format='%an %ae %cn %ce %B' 2>/dev/null | grep -iEf "$list" && bad=1
[ $bad = 0 ] && echo "no private words found" || { echo "PRIVATE WORDS FOUND"; exit 1; }
