# VERIFICATION — PaperPG37X25

Frozen revision: `PAPER.md` sha256 `7fddf8060b8184fbb3070fc013c883acd738a87d1f152c5bfb0b7787d9cd40d0`, PDF sha256 `bbb1ccc44a5c1766ef4631e26e7c01911cffe91be137ae5c629f88039f58afc7` (25 pp, 2026-12-23); Lean project `PG25` at pin
`4dc41c58552ef446410587e5c60938cbe5999293`; records in `records/`.

The paper was put through the following checks; the records are in the deposit (`records/`).

*Prior-art gate.* A frozen claim sheet of 25 rows was searched on 23 December 2026: arXiv (33 entries for
`Cameron-Liebler`), zbMATH Open (51 records), OpenAlex (21 works since 1 November 2026), Zenodo (12 relevant
records), GitHub code search, together with the author's search of 21–22 December recorded in §9. The two
published inputs, the pattern identities [GMo14, Lemma 4] and the modular equality [GMe14, Theorem 1.1], are
cited, not claimed; the classification of Theorem 1.1 and the hand lemmas of Sections 4–5 were not found in those
sources (records `GATE.md`, `SCOUT.md`). Coverage limits: paywalled issues were reached through zbMATH indexing
only, and a private or unindexed manuscript cannot be excluded.

*Supplement.* The supplement (3373 files, of which 3372 are listed in `SHA256SUMS`) was checked from a fresh
unpack. `sha256sum -c SHA256SUMS` passes on all 3372 entries. `checks_F.py --hom2` ends in `ALL CHECKS PASSED`
(17 checks: checksums; 268 and 285 histograms with 255 and 3692 certificates verified in exact rational arithmetic;
1920 integer solutions and 403 distributions; the second route; the three labellings with stabilisers 336, 42 and
14; agreement of step 2 with the stored runs; the second stage's 1 659 042 classes; and the `rupcheck.c` control).
The original supplement manifest (3372 entries) and the final deposit `SHA256SUMS` are separate manifests; the `prf` records added by the completing run are listed in the deposit manifest. The full `checks_F.py` (the checks of the author's working report `reportE.pdf` in the supplement as well as of the last step) was also run on a fresh unpack of the supplement: it reports 95 checks passed, none failed, and ends with `ALL CHECKS PASSED` (log `records/proofcheck/checks_F_full.log`). The code, certificates and logs are in the supplement. Re-executed in this verification: the proof check of step 2 (completing workload and optional rerun) and the `checks_F.py` scripts, which re-run small enumerations and certificate checks; only cross-checked from the stored records (not re-enumerated from scratch): the large lattice enumerations, the order-3 searches, the §5.1 search, the F3 search, the step-1 linear programs and the second stage.

*The proof check of step 2.* Following the instruction file that accompanies the supplement, the proof check of
step 2 was completed for the remaining five profiles (pairs of histograms) 4, 5, 6, 7 and 11 (the other eight were already proof-checked).
The completing workload was split over two machines: profile 7 on one and profiles 4, 5, 6, 11 on the other (the eight earlier profiles were checked earlier, on one machine; this is partitioned execution on two machines, not two complete reproductions); the new
`hom2_framesat_x25_28_21_prf_p*.jsonl` files were then combined in one folder. Step 2 there ends with exit code 0
and the line

`PROOF CHECK COMPLETE: every solver answer of step 2 is verified for 13 of 13 profiles; three labellings (stabilisers 14, 42, 336), the same as in the stored runs`

and `checks_F.py --hom2` then ends with `ALL CHECKS PASSED`. All 10 685 cases of the thirteen profiles now carry a
verified proof (the 288 cases of the earlier run among them). The optional rerun of step 2 without proofs gives
`RERUN COMPLETE AND IN AGREEMENT: 13 of 13 profiles give the same labellings as the stored runs`. The proof checker verifies the unsatisfiable proof of each encoded case (after blocking earlier solutions in the trial); the encoding of a case, the frame reduction and the blocking clauses are not certified by it, and the shared-encoding disclaimer of §7 applies. The records are `proofcheck_result.txt`, the `prf` files (177 files) and the printed logs of steps 4 and 5 (steps 4 and 5 are the numbered steps of the instruction file; 'docx' in the records is that instruction file); the supplement zip and its `SHA256SUMS` are in the deposit.

*The Lean core.* Selected abstract statements and arithmetic consequences of Sections 2, 4, 5 and equation (2) are formalised in Lean 4 (several as the arithmetic step only, as listed)
(Lean 4.25.0, Mathlib v4.25.0), in the project `PG25`: modules `PG25/Basic.lean`, `PG25/Lemmas.lean`,
`PG25/Geometry.lean`, `PG25/Copies.lean`, the layer-10 bridge module `PG25/Bridge.lean` and the layer-8b witness module
`PG25/SatWitness.lean`, pinned at commit `4dc41c5`. No projective space over $\mathbb{F}_7$, field or collineation group is constructed: every lemma is stated for an abstract
incidence structure, with the classical incidence numbers as hypotheses; the one concrete incidence structure is the point–line geometry of $\mathrm{PG}(3,2)$ used as a witness in `PG25/SatWitness.lean`.

- Lemma 2.1: `pencil_sum_identity` (`PG25/Basic.lean:166`) and `converse_point_sums` (`PG25/Basic.lean:187`): the
  point-sum formula, and the converse giving a rational weight function whose line sums are the indicator of the
  set `X` of larger-sum lines (the indicator condition only; the parameter `∑ u` is not derived by the Lean
  statement). The structure has unique line through two points, `q+1` points on a line, `q²+q+1` lines through a
  point and two distinct lines meeting in at most one point; a class is taken in its row-space form.
- Lemma 4.1: `residue_lemma` (`PG25/Lemmas.lean:79`): the combinatorial core, α(a) + β(b) ∈ {0, 1} in `ZMod r`
  with `r ≥ 3` forces α or β constant; the reduction of the geometric case to this statement is prose.
- Corollary 4.2: `transversal_corollary` (`PG25/Lemmas.lean:156`, arithmetic step only, a rearrangement): the consequence
  `x = (q+1)s − q(e₁+e₂)` ⇒ `(q+1)  divides  x − (e₁+e₂)`; the incidence count is prose.
- Lemma 4.3: `diag_constant` (`PG25/Lemmas.lean:136`): two {0,1}-valued functions whose difference is constant
  modulo `r ≥ 3` have constant difference.
- Lemma 4.5: `homology_r_point` and `homology_r_flag` (`PG25/Lemmas.lean:166`, `PG25/Lemmas.lean:173`, arithmetic
  steps only): the divisibility identities `x − |V| + q s − u = r k` and `s + t − u − v − N = r k`; the range
  bounds and the integrality of `N` are prose.
- Lemma 5.1: `involution_two_lines` and `involution_parity` (`PG25/Lemmas.lean:189`, `PG25/Lemmas.lean:202`,
  arithmetic steps only; `involution_parity` is a rearrangement): the alternating-sum identity `t′ = R_a + C_b − t − e₁ − e₂` and the parity
  `t − T = 2s`; parts (a), (d) and the pattern identity are prose.
- Lemma 5.3: `homology_two_s` (`PG25/Lemmas.lean:185`, trivial rearrangement only: it is `h.symm`, the hypothesis
  `a + b − u − v − N = 2s` restated): the orbit-number identity `2s = a + b − u − v − N`; parts (a), (c), (d) and
  the derivation from the pencil identities are prose.
- Lemma 5.5: `quadrangle_of_five` and `quadrangle_of_four` (`PG25/Geometry.lean:28`, `PG25/Geometry.lean:164`): five
  points with no four collinear contain a quadrangle (and the four-point form), stated for the abstract `Setup`
  (a PG(3,q)-type linear space without planes; the proof uses only the unique-line and at-most-one-point axioms,
  so the plane argument carries over, but the projective-plane instantiation is not itself formalised).
- Equation (2): `conj_fiber_card`, `orbit_fiber_card` and `invariant_copy_count` (`PG25/Copies.lean:36`, `PG25/Copies.lean:113`,
  `PG25/Copies.lean:181`): the cleared-denominator form `t |C_G(g)| = |Stab(Y)|·|{Z ∈ orbit(Y) : g·Z = Z}|` for a finite group
  acting on a finite set.

The kernel reports only standard axioms for the 33 required declarations of the gate (15 mathematical statements
and 18 bridge statements; `PG25/Bridge.lean` restates the three local definitions and the 15 statements under
their prose names): 28 depend on `propext`, `Classical.choice` and `Quot.sound`, 3 on `propext` and `Quot.sound`
only, and 2 on no axioms. The gate script prints `PASS (33 declarations, standard axioms only)` and
sweeps 153 `PG25` constants with none non-standard; the six planted defects of `tests/tamper.sh` are all rejected. The battery layers 1–9 at the pin: Gate `PASS (33 declarations, standard axioms only)`; tamper 6/6 planted defects rejected; conclusion mutations 55/55 rejected (0 survived); contradiction probe 0 contradictory (20 probed ok, 4 hypothesis-free, of the 24 theorem/lemma declarations audited (21 in the four non-bridge modules plus the three definition lemmas of `PG25/Bridge.lean`)); hypothesis ablation 42 needed, 0 unused, 0 skipped, 0 timeout (the tool does not delete instance arguments; the `[Nonempty A]`, `[Nonempty B]` assumptions of `residue_lemma` are logically unnecessary — the statement is trivial for empty types); linter 0 warnings in 6 files (library) and 0 in scratch; satisfiability (layer 8) 3 of 24 certified by the automated witness search (all hypothesis-free binders) and 21 unresolved, then layer 8b credits the 21 remaining statements as SAT-BY-WITNESS through the hand-written witnesses of `PG25/SatWitness.lean` (each a closed full application of the statement at concrete data; 0 rejected claims), reported separately from the 3 automated certificates: the 11 statements with a `Setup` binder are witnessed by the point–line geometry of $\mathrm{PG}(3,2)$ (`q = 2`, 15 points, 35 lines, which satisfies all `Setup` axioms) and the 10 arithmetic statements at small integer values; thus all 24 audited theorem/lemma declarations have Lean-checked jointly satisfiable hypotheses, and no statement is refuted or invalid; bridge inventory 8 notions, heuristic 1 has-bridge and 7 NO-BRIDGE (the layer-10 bridge module supplies three definitional restatements and 15 aliases; five of the eight inventory notions `Setup`, `Inc`, `lnPts`, `ptLines`, `IsQuad` have no separate bridge). The report and records are `records/lean_battery/`. What is
*not* formalised: anything at PG(3,7) itself; the equivalence of the row-space definition of a class with the spread definition ([CL82; Pe91]); the geometric reductions behind Lemmas 4.1, 4.3, 4.5, 5.1 and 5.3;
Lemma 5.1(a), (d) and the second clause of 5.1(c); Lemma 5.3(a), (c), (d) and the range of 5.3(b); the range bounds and the integrality of `N` in Lemma 4.5; the parameter
in the converse of Lemma 2.1; the $\mathrm{PG}(3,7)$ instantiation of Lemma 5.5 (the witness uses $\mathrm{PG}(3,2)$); Lemma 2.2 (Lemma 4 of [GMo14]) and
the modular equality (Theorem 1.1 of [GMe14]), used as published; Corollary 4.2's incidence count; and the
computational Theorems 3.1, 4.4, 4.6, 4.7, 5.2, 5.6, Proposition 5.4 and all numbers of Tables 1–6. No part of
Theorem 1.1 is formalised in full.

*Review and the later layers.* The definition bridges (layer 10) are the three lemmas and 15 aliases of `PG25/Bridge.lean`; the name and line anchors (layer 11) were checked by script (15 anchors resolve to declaration lines at the pin) and the prose-versus-code review is the independent review by four reviewer models to which the frozen revision was dispatched concurrently with the same full remit (layers 12–15 were first run on the frozen r1 text, `records/frozen_revision_r1.txt`; the revised r2 text was re-reviewed, `records/frozen_revision_r2.txt`; the final r3 text was checked in round 3, `records/frozen_revision_r3.txt`, and the few editorial corrections then applied are listed in `REVIEW_TRIAGE.md`); the reports and the disposition of every finding are in `REVIEW_TRIAGE.md` and `reviews/`. The layer numbers are the verification levels of the pipeline: 10 definition bridges, 11 name/line anchors, 12 independent review, 13 blind restatement, 14 restatement audit, 15 claim table. Layer 13: a blind restatement of the nine formalised mathematical items by a model that wrote neither the Lean nor the paper (`LAYER13_BLIND.md`, `layer13/`), compared by inspection with the Lean statements, no difference of content. The layer-8b witness module `PG25/SatWitness.lean` was added after the three review rounds; it adds no audited statement and changes no existing declaration. Layers 14 and 15: `LAYER14.md` (statement-by-statement restatement audit; it recomputed the arithmetic and corrected the order of PGL(4,7) from 2⁹ to 2¹⁰ in §1) and `LAYER15_CLAIMS.md` (claim-by-claim table from the signed gate).

## Records in the deposit

| record | place |
|---|---|
| prior-art gate and search log | `GATE.md`, `SCOUT.md` |
| statement sheet (paper ↔ Lean, all labels) | `STATEMENT_SHEET.md` |
| frozen revision hashes (final) | `records/frozen_revision_final.txt` |
| supplement and checks | `supplement/cameron-liebler-PG37-x25-stabiliser-supplement.zip`; `records/proofcheck/checks_F_hom2_local.log`, `records/proofcheck/checks_F_full.log` |
| proof check of step 2 | `records/proofcheck/proofcheck_result.txt`, `records/proofcheck/step4_machineA_only7.log`, `records/proofcheck/step4_machineB_only45611.log`, `records/proofcheck/proofcheck_step4_combined.log`, `records/proofcheck/proofcheck_step5.log`, `records/proofcheck/proofcheck_step4_rerun.log`, `records/proofcheck/independent_summary.log`, the 177 `prf` files in `records/proofcheck/prf/`, the instruction file |
| Lean sources and pin | `lean/` (commit `4dc41c5`), `PIN.md` |
| Lean gate, tamper, Check.lean | `records/lean_gate/{gate_last.log,tamper_last.log,check_out.log}` |
| battery layers 1–9 | `records/lean_battery/{report.md,report.log,summary.md,results.jsonl,lint.json,gap/}` |
| layer 13 blind restatement | `LAYER13_BLIND.md`, `layer13/`, `records/PaperPG25Blind.lean` |
| layer 14 / 15 | `LAYER14.md`, `LAYER15_CLAIMS.md` |
| reviews and triage | `reviews/` (four reports, prompts, logs), `REVIEW_TRIAGE.md` |
| numbers | `NUMBERS.md`, `REPRO.md` |
