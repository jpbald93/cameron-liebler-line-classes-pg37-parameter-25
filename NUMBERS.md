# NUMBERS — traceability of the numbers stated in the paper

Every count stated in the paper comes from a command or a record in the supplement or the records.

| number | value | source / recomputation |
|---|---|---|
| points, planes, lines of PG(3,7) | 400, 400, 2850 | q³+q²+q+1 = 400; (q²+1)(q²+q+1) = 50·57 = 2850 |
| lines of a class with x = 25 | 1425 | x(q²+q+1) = 25·57 |
| \|PGL(4,7)\| | 2¹⁰·3⁴·5²·7⁶·19 = 4 635 182 361 600 | (q⁴−1)(q⁴−q)(q⁴−q²)(q⁴−q³)/(q−1); the draft's 2⁹ was corrected to 2¹⁰ in the paper (the same order is used implicitly by the Table 1 sets column) |
| classes in a set-orbit (Table 1) | 39 414 816; 1 970 740 800; 5 912 222 400 | \|G\|/117600; \|G\|/2352; \|G\|/784 |
| stabiliser orders (Table 1) | 117600, 2352, 784 | 7²(7⁴−1), 7²(7²−1), 784; `copycount.py`, `known_classes_x25.json` |
| sizes of a spread, of a point-pencil | 50, 57 | q²+1 = 50; q²+q+1 = 57 |
| 55, 58, 114, 16, 66, 10, 18, 8, 57, 106, 1, 0, 50 | fixed point/line counts of the twelve types (Table 2) | `conjclasses.py 7 …` (`conjclasses_q7.log` ALL COMPLETE) |
| number of types of prime order | 12 | `conjclasses_q7.log` |
| copies (Table 2): order 7 (3,1) | 294, 294, 882 (×2), total 2940 | `copycount_q7.log` ALL COPY COUNTS AGREE; `sym_q7_r7_8_8_x25.json` |
| copies order 5 | 16, 16, total 32 | `sym_q7_r5_0_0_x25.json` |
| copies involution two skew lines | 14 112, 28 224, 84 672 (×2), total 254 016 | `inv66_summary_x25.json`, `copycount_q7.log` |
| copies homology order 2 | 100 548, 804 384, 2 413 152 (×2), total 6 636 168 | `hom2_x25_28_21_final_stage2.json`, `copycount_q7.log`; 4·1 659 042 = 6 636 168 |
| classes for (28,21) | 1 659 042 = 50 274 + 402 192 + 1 206 576 | 3·5 630 688/s for s = 336, 42, 14; `hom2_x25_28_21_final_stage2.json` |
| classes order 3 with ten fixed points | 1512 = 2·(252 + 504) | `cs4_summary_x25*.json`; `checks_F.py` PASS (by_class 252/252/504/504) |
| Table 3 nodes/ranks | s, k, rank, d_H, nodes | `sym_*`, `cert_sym_*`, `cert_summary.json`; `checks_F.py` (28 types, 28 certified reruns, ≥28 lattices certified) |
| order 5 tree | 9.7·10⁷ nodes; d_H = 5 | `sym_q7_r5_0_0_x25.json` / box logs |
| order 7 (3,1) tree | 3.8·10⁶ (half tree) | `sym_q7_r7_8_8_x25.json`; `checks_F.py` |
| order 19, 7 (1,1), (8,57), (57,106) | none | `sym_q7_r19_1_0_x25.json`, `sym_q7_r7_1_1_x25.json`, `sym_q7_r7_8_57_x25.json`, `sym_q7_r7_57_106_x25.json` |
| order-3 two-skew-lines cases | 72 patterns; 64 excluded for x=25, 8 enumerated (1.1·10⁹ nodes); x=24: 70 + 2 (3.2·10⁸); x=21/18: 72 excluded | `cert_cs_r3_16_66_x*.jsonl`; `checks_F.py` PASS; CP-SAT INFEASIBLE 10 cases |
| order-3 homologies pairs/cases (Table 4) | 34 orbits for x=25 (nodes 9,9,16, 6.1·10⁶), 7 for 24, 4 for 21, 6 for 18, 4 for 1 | `hom3_x*.jsonl`, `hom3_x*_patterns.json`; `checks_F.py` PASS (116 and 2794 for x = 1, 2) |
| order-3 ten fixed points (Table 5) | 2 764 966 solutions; 7854 pass; 676 reps; 2.8·10⁹ nodes; 9 classes | recomputed sums of `cs4_summary_x25.json`; `checks_F.py` PASS |
| order-3 relations (4) solutions | x = 24: 137 640, 716 800, 276 668 (0,0,60 pass; 12 reps; 3.6·10⁷ nodes); x = 21: 72 592, 424 032, 194 096 (none); x = 18: 31 864, 198 296, 102 728 (0,200,2; 39 reps; 3.1·10⁷ nodes) | `cs4_summary_x{24,21,18}.json`; `checks_F.py` PASS |
| involution two skew lines | 40 pairs, 720 labelled patterns, 36 families, 8 min on two cores, ≤6201 options; x=21: 4 pairs, 36 patterns; x=18: 11, 248 | `inv66_summary_x25.json`, `checks_F.py` PASS |
| homologies order 2: pairs of (|U|,|V|) | 48; 36 no local types; 4 Farkas (certificates); 8 open (4 pairs separately: F1 4, F2 4? F2 and F3: 12 form F1∪F2∪F3) | `hom2_farkas.py 25 --verify`; `checks_F.py` PASS |
| F3 nodes/jobs | (20,45): 252 jobs 5.7·10⁶; (45,20): 1038 jobs 3.6·10⁷; (12,37): 1257 jobs 7.7·10⁷; (37,12): 1266 jobs 1.2·10⁷; stabiliser 24; one labelling each, no class | `hom2_x25_*_s1.json`; `checks_F.py` PASS |
| step 1 histograms | 268 h, 285 g; 255 excluded alone; 3692 pairs excluded; 13 open | `hom2_histcert_x25_28_21.json`; verify PASS |
| second route | 1920 integer solutions; 403 distributions; 240 in two ways; 22 checked proof; 169 way (a), 76 way (b) | `hom2_dist_x25_28_21.json`, `hom2_distsat_summary_x25_28_21.json`; `checks_F.py` PASS |
| step 2 cases | 13 profiles: 6, 68, 68, 68, 837, 837, 837, 7049, 2, 6, 68, 837, 2 (total 10 685); earlier checked proofs 288; completed for profiles 4,5,6,7,11 | `hom2_framesat_x25_28_21_cub*.jsonl`; `proofcheck.py --status`; `records/proofcheck/proofcheck_result.txt` (`PROOF CHECK COMPLETE: 13 of 13`) |
| proof check total | 10 685 cases with verified proofs; 13 of 13 profiles; stabilisers 14, 42, 336 | `records/proofcheck/` (174 `prf` files + logs) |
| independent rerun of step 2 | 13 of 13 profiles agree | `records/proofcheck/proofcheck_step4_rerun.log` |
| checks_F.py --hom2 | 17 checks, ALL CHECKS PASSED | `records/proofcheck/checks_F_hom2_local.log`, `.../proofcheck_step5.log` |
| full checks_F.py | 95 PASS, 0 FAIL, ALL CHECKS PASSED | fresh unpack; `records/proofcheck/checks_F_full.log` |
| supplement files | 3373 files; 3372 SHA256SUMS entries | `sha256sum -c SHA256SUMS` (fresh unpack) |
| Lemma 2.2 / modular equality tests | 9 classes (6 known + 3 trivial), all 2850 lines | `pattern_identity.py`; `checks_F.py` PASS |
| Lemma 5.3 tests | 924 involutory homologies: 350 BD/BD*, 56 each D,D*,CP,CP* | `hom2_known.py`; `checks_F.py` PASS |
| trivial classes | 116 and 2794 (x=1,2) order-3 homology; 32, 112, 32, 112 (x=1,2,48,49) involution two skew lines; 32, 112, 116, 2794 in other searches | `checks_F.py` PASS |
| Lean gate | 33 declarations (15 statements + 18 bridges); 153 constants swept, 0 nonstandard | `lean/gate.sh` log (`records/`), `records/lean_battery/` |
| Lean build | 3022 jobs, exit 0 | `lake build PG25` log |
| Lean battery | 24 theorem/lemma declarations audited; 55 mutants killed; ablation 42 needed, 0 unused; 3/24 satisfiable certified by layer 8 plus 21/24 SAT-BY-WITNESS (layer 8b, 0 rejected claims), 24/24 with Lean-checked satisfiable hypotheses; linter 0 warnings in 6 files; bridge inventory 8 notions (heuristic 1/7) | `records/lean_battery/report.md` (pin `4dc41c5`) |
| Lean theorem count | 24 theorem/lemma declarations audited (21 `*_sat` witness theorems are not audited targets) | battery report `records/lean_battery/` |
