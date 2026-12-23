#!/bin/bash
# tests/tamper.sh — six planted statement defects for PaperPG37X25 (PG25).
set -u
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p checks/evidence
LOG=checks/evidence/tamper_last.log
: > "$LOG"
log()  { printf '%s\n' "$*" >> "$LOG"; }
FAILED=0
mutate() {
  local f="$1" old="$2" new="$3"
  cp "$f" "$f.bak"
  python3 - "$f" "$old" "$new" <<'PY'
import sys
f, old, new = sys.argv[1], sys.argv[2], sys.argv[3]
s = open(f).read()
assert s.count(old) >= 1, "pattern not found: " + old[:60]
t = s.replace(old, new, 1)
assert t != s
open(f, "w").write(t)
PY
  if [ $? -ne 0 ]; then log "MUTATION-FAILED-TO-APPLY $f"; FAILED=1; cp "$f.bak" "$f"; rm -f "$f.bak"; return 1; fi
}
check() {
  local name="$1" f="$2" old="$3" new="$4"
  mutate "$f" "$old" "$new" || return
  out=$(lake env lean "$f" 2>&1); rc=$?
  if [ "$rc" -eq 0 ]; then
    log "NOT OK $name survived"; log "$(printf '%s\n' "$out" | tail -15)"
    echo "NOT OK $name survived"; FAILED=1
  else
    log "ok $name rejected (exit $rc)"; log "$(printf '%s\n' "$out" | tail -6)"
    echo "ok $name rejected"
  fi
  cp "$f.bak" "$f"; rm -f "$f.bak"
}
B=PG25/Basic.lean
L=PG25/Lemmas.lean
G=PG25/Geometry.lean
C=PG25/Copies.lean
check "pencil_sum_identity_coeff" "$B" "((S.q : ℚ) + 1) * x + (S.q : ℚ) * ((S.q : ℚ) + 1) * (if m ∈ X then 1 else 0) := by" "((S.q : ℚ) + 1) * x + (S.q : ℚ) * ((S.q : ℚ) + 1) * (if m ∈ X then 2 else 0) := by"
check "converse_point_sums_rhs" "$B" "(∀ l, l ∈ X ↔ (∑ P ∈ S.lnPts l, w P) = (S.q + 1 : ℤ) * x + (S.q : ℤ) * (S.q + 1)) ∧" "(∀ l, l ∈ X ↔ (∑ P ∈ S.lnPts l, w P) = (S.q + 1 : ℤ) * x + (S.q : ℤ) * (S.q + 2)) ∧"
check "residue_lemma_disjunction" "$L" "(∀ a a', α a = α a') ∨ (∀ b b', β b = β b') := by" "(∀ a a', α a = α a') ∧ (∀ b b', β b = β b') := by"
check "diag_constant_conclusion" "$L" "∀ P Q, a P - b P = a Q - b Q := by" "∀ P Q, a P - b P = a Q - b Q + 1 := by"
check "quadrangle_of_five_bound" "$G" "(hno4 : ∀ l : L, (A.filter (fun P => S.Inc P l)).card ≤ 3) :" "(hno4 : ∀ l : L, (A.filter (fun P => S.Inc P l)).card ≤ 4) :"
check "invariant_copy_count_rhs" "$C" "      = Nat.card (MulAction.stabilizer G Y)
        * Nat.card {Z : X // (∃ x : G, x • Y = Z) ∧ g • Z = Z} := by" "      = Nat.card (MulAction.stabilizer G Y)
        + Nat.card {Z : X // (∃ x : G, x • Y = Z) ∧ g • Z = Z} := by"
if [ "$FAILED" -eq 0 ]; then
  echo "ALL 6 TAMPERING TESTS REJECTED"
else
  echo "TAMPERING TESTS FAILED"; exit 1
fi
