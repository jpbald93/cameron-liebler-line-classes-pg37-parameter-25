# PaperPG37X25 deposit

*Cameron–Liebler line classes of PG(3,7) with parameter 25 and a non-trivial stabiliser, with a Lean 4 core*
(house format of the author's manuscript of 22 December 2026; pinned Lean commit `4dc41c5`; gate 25 rows).

* `PAPER.md`, `paper.pdf`, `paper.tex` — the paper and its LaTeX source.
* `GATE.md`, `SCOUT.md` — the stage-0 prior-art gate on the frozen 25-row claim sheet and its search log.
* `STATEMENT_SHEET.md` — every numbered result and its label (Lean in abstract form, checked computation, cited, prose) and its Lean declaration.
* `VERIFICATION.md` — the Lean battery (layers 1–9), layers 10–15, reproduced computations and what was not re-run.
* `REPRO.md` — reproduction record from a fresh unpack (checksums, `checks_F.py`, the proof check of step 2 on two independent machines).
* `LAYER13_BLIND.md`, `layer13/`, `records/PaperPG25Blind.lean` — the blind restatement (writer: a model that wrote neither the Lean nor the paper; extract, prompt, reply, timing, type-check).
* `LAYER14.md`, `LAYER15_CLAIMS.md` — restatement audit and claim-by-claim table from the gate.
* `REVIEW_TRIAGE.md`, `reviews/` — the reviewer reports, prompts and logs (concurrent full-remit reviews of one frozen revision), and the disposition of every finding.
* `lean/` — Lean 4 sources at the pinned commit: `PG25/Basic.lean`, `PG25/Lemmas.lean`, `PG25/Geometry.lean`, `PG25/Copies.lean`, `PG25/Bridge.lean`, `PG25/SatWitness.lean`, `PG25.lean`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `gate.sh`, `tests/tamper.sh`, `Check.lean`.
* `records/` — gate/tamper/check logs, the Lean battery report and gap report, the proof-check records (`records/proofcheck/`: `proofcheck_result.txt`, the `prf` files, the printed logs of steps 4 and 5, and the instruction file).
* `supplement/` — the supplement zip as shipped and the author's draft PDF of 22 December 2026.
* `scripts/` — the paper conversion and assembly scripts and the house format/build checkers.
* `NUMBERS.md` — every number in the paper with the command or record that produced it.

Verify from a fresh unpack:

```
sha256sum -c SHA256SUMS
python3 namecheck.py
python3 scripts/check_paper_format.py PAPER.md --final --lean-tree lean --pdf paper.pdf
cd lean && bash gate.sh && bash tests/tamper.sh     # needs Lean 4.25.0 + Mathlib at the pinned rev
```
