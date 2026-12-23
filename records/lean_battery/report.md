# leancheck — pg37x25lean (2026-12-23 04:18 UTC)

- path: $HOME/pg37x25lean
- HEAD: 4dc41c58552ef446410587e5c60938cbe5999293
- uncommitted entries: 0

## Layers 1-2 — gate and tamper
```
PASS (33 declarations, standard axioms only)
ok pencil_sum_identity_coeff rejected
ok converse_point_sums_rhs rejected
ok residue_lemma_disjunction rejected
ok diag_constant_conclusion rejected
ok quadrangle_of_five_bound rejected
ok invariant_copy_count_rhs rejected
ALL 6 TAMPERING TESTS REJECTED
```
## Layers 4,5,8 — mutations, contradiction probe, satisfiability
# Lean statement audit (compute host)

Generated 2026-12-23 04:27 UTC

## TOTAL (per repo, duplicates counted in each repo)
{"thm": 24, "mut": 55, "killed": 55, "surv": 0, "tout": 0, "contra": 0, "sat": 3, "unres": 21, "nohyp": 0, "invalid": 0}

Baseline failures (files skipped): 0

## pg37x25lean
- theorems: 24
- step 1 mutants: 55 | killed 55 | killed-timeout 0 | SURVIVED 0 | unattributed 0
- step 2a contradiction probe: CONTRADICTORY 0 | ok 20 | no-hyp 4 | invalid 0 | timeout 0
- step 2b satisfiable: CERTIFIED 3 | unresolved 21 | stmt-invalid 0 | llm-error 0
- step 2b+ satisfiable by linked hand-written witness (separate from CERTIFIED): 21 [21 of them not certified by step 2b] | rejected claims 0
  - SAT-BY-WITNESS `bridge_isCL_iff` <- `PG25.bridge_isCL_iff_sat` (route name, closed application 9/9 args)
  - SAT-BY-WITNESS `bridge_lsumQ` <- `PG25.bridge_lsumQ_sat` (route name, closed application 9/9 args)
  - SAT-BY-WITNESS `bridge_nCount` <- `PG25.bridge_nCount_sat` (route name, closed application 9/9 args)
  - SAT-BY-WITNESS `card_lines_through_eq_one` <- `PG25.card_lines_through_eq_one_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `converse_point_sums` <- `PG25.converse_point_sums_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `diag_constant` <- `PG25.diag_constant_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `homology_r_flag` <- `PG25.homology_r_flag_sat` (route name, closed application 14/14 args)
  - SAT-BY-WITNESS `homology_r_point` <- `PG25.homology_r_point_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `homology_two_s` <- `PG25.homology_two_s_sat` (route name, closed application 7/7 args)
  - SAT-BY-WITNESS `int_dvd_small` <- `PG25.int_dvd_small_sat` (route name, closed application 6/6 args)
  - SAT-BY-WITNESS `involution_parity` <- `PG25.involution_parity_sat` (route name, closed application 4/4 args)
  - SAT-BY-WITNESS `involution_two_lines` <- `PG25.involution_two_lines_sat` (route name, closed application 17/17 args)
  - SAT-BY-WITNESS `mem_lnPts` <- `PG25.mem_lnPts_sat` (route name, closed application 9/9 args)
  - SAT-BY-WITNESS `nCount_eq_of_CL` <- `PG25.nCount_eq_of_CL_sat` (route name, closed application 13/13 args)
  - SAT-BY-WITNESS `pencil_sum_identity` <- `PG25.pencil_sum_identity_sat` (route name, closed application 11/11 args)
  - SAT-BY-WITNESS `quadrangle_of_five` <- `PG25.quadrangle_of_five_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `quadrangle_of_four` <- `PG25.quadrangle_of_four_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `residue_lemma` <- `PG25.residue_lemma_sat` (route name, closed application 9/9 args)
  - SAT-BY-WITNESS `sum_line_point_swap` <- `PG25.sum_line_point_swap_sat` (route name, closed application 9/9 args)
  - SAT-BY-WITNESS `transversal_corollary` <- `PG25.transversal_corollary_sat` (route name, closed application 6/6 args)
  - SAT-BY-WITNESS `zmod_three` <- `PG25.zmod_three_sat` (route name, closed application 2/2 args)
  - no mutants generated (manual look): mem_lnPts, quadrangle_of_five, quadrangle_of_four

## Layers 6,9 — hypothesis ablation and bridge inventory
# gap checks (ablation + bridge inventory)

## hypothesis ablation
jobs 42 | UNUSED 0 | NEEDED 42 | SKIP 0 | timeout 0 | bad-control decls 0


see inventory.md for the definition table
## Layer 7 — unused-variable linter
linter (library): 0 warnings in 6 files
linter (scratch): 0 warnings in 0 files

## Verdict
| check | result |
|---|---|
| gate (layer 1) | PASS (33 declarations, standard axioms only) |
| tamper (layer 2) | 6/6 planted defects rejected, ALL TAMPERING TESTS REJECTED |
| baseline build | 6 of 6 files ok |
| conclusion mutations (layer 4) | **55/55 rejected** (55 by error, 0 by timeout/heartbeat); 0 SURVIVED, 0 unattributed |
| contradiction probe (layer 5) | 0 contradictory, 20 probed ok — no-hyp 4 |
| satisfiability (layer 8) | 3/24 certified [0 with hypotheses, 3 hypothesis-free binders, 0 closed], 21 unresolved, 0 stmt-invalid |
| satisfiability by linked hand-written witness (layer 8b, separate) | 21 theorems linked (21 not certified by layer 8); 0 rejected claims; layer 8 + 8b: 24/24 credited, 0 unresolved |
| hypothesis ablation (layer 6) | 42 needed, **0 unused**, 0 skipped, 0 timeout; bad controls 0 |
| linter, library (layer 7) | 0 warnings in 6 files |
| linter, scratch (layer 7) | 0 warnings in 0 files |
| bridge inventory (layer 9) | 8 notions, 1 has-bridge, 7 NO-BRIDGE (see inventory.md) |
LEANCHECK DONE Wed Dec 23 04:29:21 AM UTC 2026
