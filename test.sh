#!/bin/sh
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cc -std=c11 -Wall -Wextra project_code.c -o "$tmp/quiz"
"$tmp/quiz" > "$tmp/result" <<'INPUT'
4
Ibrahim
1
What is 6 times 7?
42
10
3
Ibrahim
42
3
Ibrahim
5
Ibrahim
4
Ali
3
Ali
41
5
Ali
6
INPUT
grep -q '^Score: 10$' "$tmp/result"
grep -q '^Score: 0$' "$tmp/result"
test "$(grep -c '^Question 1: Answered' "$tmp/result")" -eq 2
echo "Score retention and separate player progress passed."
