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

