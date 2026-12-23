#!/usr/bin/env python3
import sys, hashlib
root='/home/work/.genteam/agents/agent_r7dvtqfv8ctz'
v=open(root+'/work/pg37x25/paper/verification.md').read().split('\n',1)[1].strip()
paper_sha=hashlib.sha256(open(root+'/AFM/PaperPG37X25/PAPER.md','rb').read()).hexdigest()
pdf_sha=hashlib.sha256(open(root+'/AFM/PaperPG37X25/paper.pdf','rb').read()).hexdigest()
head="""# VERIFICATION — PaperPG37X25

Frozen revision: `PAPER.md` sha256 `%s`, PDF sha256 `%s` (25 pp, 2026-12-23); Lean project `PG25` at pin
`4dc41c58552ef446410587e5c60938cbe5999293`; records in `records/`.

""" % (paper_sha, pdf_sha)
tail="""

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
"""
open(root+'/AFM/PaperPG37X25/VERIFICATION.md','w').write(head+v+tail)
print('VERIFICATION.md written', paper_sha[:8], pdf_sha[:8])
