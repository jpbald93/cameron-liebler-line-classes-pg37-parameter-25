# REPRO — reproduction of the supplement from a fresh unpack

Source message: DM 24242847 (Josh Bald), three attachments fetched on 2026-12-23:
`cameron-liebler-PG37-x25-nontrivial-stabiliser.pdf` (499 541 B, sha256 `ab17ec7602bbc546a27f4a6cf751ab598453b3108131effdc7efc7c58f5cec74`),
`cameron-liebler-PG37-x25-stabiliser-supplement.zip` (10 266 197 B, sha256 `7f9e5f4c59168760c81ed6722bf4d95fd42342a58926a62f32401746fe8a470f`),
`Agent instructions - proof check.docx` (10 700 B, sha256 `ce690640261fb89ccd23294422ce9ca841a3f1a70f898c980454573a75d66ba6`).

## 1. Fresh unpack and checksums

* Unpacked `supplement.zip`: 3373 files; `sha256sum -c SHA256SUMS` → 3372/3372 OK (0 mismatches).
* `python3 proofcheck.py --status` before any work: 8 of 13 profiles proof-checked; open: 4, 5, 6, 7, 11.

## 2. The checks_F.py checks

* `python3 checks_F.py --hom2` on a fresh unpack: **17 PASS, 0 FAIL**, last line `ALL CHECKS PASSED`
  (1 min 22 s; log `records/proofcheck/checks_F_hom2_local.log`). It covers the checksums, the 268 + 285
  histograms and the 255 + 3692 exact rational certificates, the 1920 integer solutions / 403 distributions,
  the independent enumeration for 5 pairs (`intsol.c`), the collector rerun, the three labellings with
  stabilisers 336, 42, 14, agreement of step 2 with the stored runs (8 proof-checked profiles then),
  the second stage's 1 659 042 classes, and the `rupcheck.c` positive and negative controls.
* `python3 checks_F.py` (full: the checks of the working report as well as of the last step) on a fresh
  unpack: **95 PASS, 0 FAIL**, last line `ALL CHECKS PASSED` (log `records/proofcheck/checks_F_full.log`).
  It re-runs small enumerations, the order-7 and order-3 case splits, the homologies-of-order-3 searches and
  the involution reruns, and the certificate recomputation for one lattice; a a portable OS copy fails in fpylll
  with a float-type error unrelated to the supplement, so the passing full run is the one recorded.
* Not done: a from-scratch re-enumeration of all lattices (the supplement's certified records are re-checked
  by `checks_F.py`, not re-enumerated); the proof-check step 2 was also repeated without proofs (below).

## 3. The proof check of step 2 (instruction docx), split over two machines (partitioned execution)

Following `Agent instructions - proof check.docx` exactly: nothing was edited, only new files were added;
the two-machine split was profile 7 on one machine and profiles 4, 5, 6, 11 on the other; then the new
`hom2_framesat_x25_28_21_prf_p*.jsonl` files were combined in one folder and steps 4 and 5 run there.

| step | result |
|---|---|
| step 4, machine A, `--cores 28 --only 7` | 118 tasks, 7049 cases; exit as expected `PROOF CHECK NOT COMPLETE: 9 of 13 profiles proof-checked; open: [4, 5, 6, 11]` (log `step4_machineA_only7.log`) |
| step 4, machine B, `--cores 16 --only 4,5,6,11` | 54 tasks, 3228 cases; `PROOF CHECK NOT COMPLETE: 12 of 13 profiles proof-checked; open: [7]` (log `step4_machineB_only45611.log`) |
| combined folder, step 4 `--cores 16` | exit code 0, last line `PROOF CHECK COMPLETE: every solver answer of step 2 is verified for 13 of 13 profiles; three labellings (stabilisers 14, 42, 336), the same as in the stored runs` (177 `prf` files copied to `records/proofcheck/prf/` (174 from the completing run plus the 3 of the earlier profiles); log `proofcheck_step4_combined.log`) |
| combined folder, step 5 `checks_F.py --hom2` | **17 PASS, 0 FAIL**, `ALL CHECKS PASSED` (log `proofcheck_step5.log`) |
| optional rerun of step 2 without proofs, on the first machine | `RERUN COMPLETE AND IN AGREEMENT: 13 of 13 profiles give the same labellings as the stored runs` (log `proofcheck_step4_rerun.log`) |

All 10 685 cases (6+68+68+68+837+837+837+7049+2+6+68+837+2) of the thirteen profiles now carry a proof
verified by `rupcheck.c` (the 288 cases of the earlier run and the 120 already present for profile 11 among
them). `proofcheck_result.txt` (unchanged machine-side file, copied to `records/proofcheck/`) records both
the NOT COMPLETE lines of the two partial runs and the final `PROOF CHECK COMPLETE` line.

## 4. Non-computational records

* Prior-art gate: `GATE.md` (25 rows, decision `REFRAME`), `SCOUT.md`; `check_gate.py` passed.
* Lean core at commit `4dc41c5`: `records/lean_battery/` (battery layers 1–9: report and log, gap report,
  lint, summary), `records/lean_gate/` (gate, tamper and Check.lean logs).
* Review and layer records: `REVIEW_TRIAGE.md`, `LAYER13_BLIND.md`, `LAYER14.md`, `LAYER15_CLAIMS.md`.
