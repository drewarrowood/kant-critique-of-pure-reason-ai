#!/bin/sh
# check.sh — Lean 4 Prüfung aller Formalisierungen / Lean 4 check of all formalizations
cd "$(dirname "$0")" || exit 1
LEAN="${LEAN:-lean}"
command -v "$LEAN" >/dev/null 2>&1 || LEAN=/home/box/.elan/bin/lean
fail=0
for f in Aesthetik Analytik Dialektik Methodenlehre; do
  out=$("$LEAN" -o "$f.olean" "$f.lean" 2>&1); rc=$?
  if [ $rc -ne 0 ]; then echo "FEHLER / ERROR $f.lean"; echo "$out"; fail=1; else echo "ok $f.lean"; fi
  echo "$out" | grep -v '^$' | sed 's/^/    /'
done
out=$(LEAN_PATH=. "$LEAN" KrV.lean 2>&1); rc=$?
if [ $rc -ne 0 ]; then echo "FEHLER / ERROR KrV.lean"; echo "$out"; fail=1; else echo "ok KrV.lean"; fi
hits=$(python3 - <<'PYEOF'
import re,glob
for f in sorted(glob.glob('*.lean')):
    t=open(f,encoding='utf-8').read()
    t=re.sub(r'/-.*?-/', lambda m: '\n'*m.group(0).count('\n'), t, flags=re.S)
    t=re.sub(r'--[^\n]*', '', t)
    for i,l in enumerate(t.split('\n'),1):
        if re.search(r'\b(sorry|axiom|admit|sorryAx|native_decide|implemented_by|extern)\b', l):
            print(f, i, l.strip())
PYEOF
)
if [ -n "$hits" ]; then echo "$hits"; echo "sorry/axiom gefunden / found"; fail=1; else echo "kein sorry, kein axiom, kein admit im Code (Commentare ausgenommen) / no sorry, no axiom, no admit in code (comments excluded)"; fi
rm -f ./*.olean
exit $fail
