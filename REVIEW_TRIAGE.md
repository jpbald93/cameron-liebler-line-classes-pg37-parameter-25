# REVIEW_TRIAGE — PaperPG37X25

## Round 1 — four concurrent full-remit reviews on one frozen revision

Frozen revision (r1): `PAPER.md` sha256 `15e0279461c2236abb36ea577eb9a687424236d5a639cb2557ace74a1eab0bab`,
PDF sha256 `d3c6d92067e639f9c0bb86699a64d547e94ba77ccbb343b85e055bfa7a3f57b0`, Lean pin `4d4c2e2`.
Prompt `reviews/prompt_full_r1.txt` (sha256 `4adfa070…`), sent concurrently at 01:14Z 2026-12-23 to:

| family | model ref | report | chars | time | verdict |
|---|---|---|---|---|---|
| Astra | `gpt-6.3-astra` (effort high) | `reviews/REVIEW_ASTRA63_R1.md` | 22 774 | 252 s | major revision |
| Opus | `claude-opus-5-5` (effort low) | `reviews/REVIEW_OPUS55_R1.md` | 6 382 | 79 s | minor revision |
| Fable | `claude-fable-5-2` (effort medium) | `reviews/REVIEW_FABLE52_R1.md` | 14 133 | ~6 min | major revision |
| Argon | `gemini-4-argon` | `reviews/REVIEW_FULL_R1_ARGON.md` | 7 556 | 41 s | minor revision |

All four reports exist and were dispositioned; none failed. (The reports are by automated models; they are not
human referees.) Findings are merged by subject; every finding of every report is covered by a row below.
`A` = Astra, `O` = Opus, `F` = Fable, `R` = Argon.

| # | finding (sources) | disposition |
|---|---|---|
| T1 | Displayed equations referenced as (1)–(4) but unnumbered; collision with Lemma 2.2 parts (R F2, O F1, F F2, A F22) | **Applied.** Tags `\tag{1}`–`\tag{4}` added to the four displays; the references now resolve; Lemma 2.2 items keep the source numbering. |
| T2 | Lemma 2.2(4): paper has χq²(q+1), gate/SCOUT C3 have /2 (R F1, F F4, A F2, O F11) | **Applied to records; paper unchanged.** Argon's direction is wrong: the paper formula χq²(q+1) is correct (star: q²(q+1); `pattern_identity.py` passes with it on nine classes). Gate/SCOUT corrected in place + reconciliation addendum; LAYER14/15 aligned. |
| T3 | Boxed records: |PGL(4,7)| = 2⁹ in gate/SCOUT (R F7, F F5, A F13, O F11) | **Applied.** Paper already 2¹⁰ (layer 14 correction); gate/SCOUT corrected in place + addendum. Semisimple criterion rewritten as f(t) ↦ λ⁻⁴f(λt); "cyclic subgroups" wording added in the addendum. |
| T4 | §2: class ↔ g-invariant integer point function needs |Y| = 57x (∑w = 456x) (A F1) | **Applied.** Sentence completed with 57x / 456x; the CP-SAT description now includes ∑|A_i|n_i = x(q+1)(q²+q+1) (|X| = 57x), which `orbit_cp.py` indeed imposes. |
| T5 | Normaliser orbit counts 72 / 48 / 5.1 centraliser are under a subgroup (A F4, F F18) | **Applied.** Wording: subgroup fixing the two lines / E and E′ induces PGL(2,7); the full normaliser would leave 38 / 44 (10 feasible for x=25) patterns; searching all is a harmless over-count. §5.1: subgroup of the centraliser preserving L1,L2; the full centraliser (containing the eigenline interchange) is used to expand classes. |
| T6 | Lemma 4.5 proof counts q², bounds q², should be q²−1 (O F2, F F3, A F12) | **Applied.** (b), (c), both proof counts and the following bound changed to q²−1 (for q=7,r=3 the multiples of 3 are unchanged at 48). No Lean statement carries these bounds. |
| T7 | Lean coverage overstated: arithmetic-step statements presented as lemmas; missing parts (O F3, F F1, A F17–F18, R F3–F4) | **Applied.** §8 and STATEMENT_SHEET now say "selected abstract statements", mark the arithmetic-step declarations `(arithmetic step only, hypotheses assumed)`, add the missing parts to "not formalised" (5.1(a),(d); 5.3(a),(c),(d); bounds and integrality of N; parameter of the converse; plane instantiation; spread/row-space equivalence), describe the 18 bridges as definitional restatements, and restrict the §7 sentence. |
| T8 | `converse_point_sums` gives the indicator condition, not parameter x (A F3, O F4) | **Applied.** §8 and the sheet state that only the indicator condition is proved; the parameter is not derived. |
| T9 | `quadrangle_of_five` stated for `Setup`, not a projective plane (O F5, F F10, A F18) | **Applied in text** (§8 and sheet: abstract PG(3,q)-type setup without planes; proof uses only the unique-line and at-most-one-point axioms; plane instantiation not formalised). No code change (would change the pin for a cosmetic hypothesis weakening). |
| T10 | `Lemmas.lean` docstring lists nonexistent `homology_r_line`; wrong letters (O F6, F F11, A F10) | **Applied.** Docstring corrected in place (same line count) in new commit `2573690`; the battery was re-run at that commit. Statement sheet `diag_constant` marked core. |
| T11 | Statement sheet file lengths/line anchors/domains wrong (A F10, F F6, A F18) | **Applied.** Lengths updated (Basic 239, Lemmas 208, Geometry 173, Copies 197, Bridge 47, PG25.lean 5, Check 54); all 15 anchors re-checked by the format checker; domain paragraph rewritten (Setup vs arithmetic vs group action; bridges are restatements). |
| T12 | §7(3) "three of the four order-7 types" vs Table 3 "two" (O F7, F F15) | **Applied.** Text now "two of the four types" (matches `chk_sym_q7_r7_1_1_x25.json`, `..._8_57_x25.json`). |
| T13 | §7 "one program and one basis each" vs §4.4(vi) 52 second-basis runs (F F14, A F16) | **Applied.** "made with one program; 52 of them repeated on a second basis (§4.4(vi))". |
| T14 | §7/Table 6 stale state: five pairs without checked proofs; ᵖ marks only 8 rows (A F16, F F16) | **Applied.** §7 now states the final position (all 13 pairs proof-checked, 10 685 cases); Table 6 caption explains that ᵖ marks the initial-run 8 pairs and the completing run extended the proofs to all 13 (the ᵖ marks themselves were kept as a record of the initial run). |
| T15 | Abstract/§1: "six types" settled by fixed lines; order-2 and 3 searches all "integer arithmetic" (O F9, A F14) | **Applied.** Abstract: five types by fixed lines, the fixed-point-free involution by d_H = 2 (Smith form). §1: integer filters and order-2 searches are integer; restricted order-3 enumerations use the certified floating-point enumeration. |
| T16 | §1/§7 "nothing checked by another person" vs §8 four reviewer families; independence overclaim (R F5, O F8, F F23–F24, A F21) | **Partially applied.** §1/§7 say "outside the automated verification recorded in §8 (machine runs and model reviews, not a human referee)"; §8 identifies the four reviewer models as automated and the two machine runs as a work split, not two complete reproductions. The title block (`*Final version, …*` + pin) is kept: the house format checker requires it and strips it from the PDF, so it is not a printed version label or draft paragraph. Layer numbers are defined in §8. |
| T17 | §2 D description disagrees with §1 (BD vs BD*) (O F10) | **Applied.** §2 now "obtained from BD by exchanging …", consistent with §1 and the abstract ("its derived class"). |
| T18 | Nearest-vector wording needs qualification (A F11) | **Applied.** "at squared distance k/4 … the universal minimum for integer vectors (a coset can have no such vector; [partD, Prop. 2.3])". |
| T19 | "between 14 and 50" invariant sextics for order 19 (A F3) | **Applied.** Parenthetical removed; "a basis of the H-invariant forms of degree 6". |
| T20 | CP identification by invariants, not by construction (A F9, F F20) | **Applied.** §2 now says "(no canonical-form comparison with a representative constructed independently from [CP17] is recorded in the supplement)"; Theorem 1.1 uses the stored representatives. |
| T21 | Second-route distribution ambiguity: l does not fix p (A F8) | **Applied.** Parenthetical added: line-type counters fixed to the distribution, point-type counts remain variables. |
| T22 | DRUP proof check overclaim (A F7) | **Partially applied.** §8 states that the checker verifies the UNSAT proof of each encoded case after blocking, and not the encoding, frame reduction or blocking clauses; the shared-encoding disclaimer of §7 is referenced. The proof checker is `rupcheck.c` as shipped. |
| T23 | [partD] cited as inaccessible draft; author name/date/Zenodo count inconsistencies (F F19, F F27, F F6) | **Applied.** [partD] now the Zenodo record 25546305 with title/DOI; SCOUT author "Joshua Bald", dates 00:16–00:25Z, Zenodo newest 50; gate addendum records renumbering (§9) and lean-name replacement; gate addendum notes the author's notes [Ba26e,Ba26f,Ba26g] were not read in full (C6,C8,C10 remain NONE-FOUND without priority). |
| T24 | Gate dependency links C12/C19 wrong; formalization_started_at null; C22/C23 §7/§8 references (F F6, A F23) | **Applied.** Gate addendum and in-place row edits: C12 relies on C4,C8; C19 also on C18; `formalization_started_at: 2026-12-23T00:40:00Z`; renumbering note §8→§9. |
| T25 | §6 "So a seventh class" logic (F F22) | **Applied.** "Thus, by Theorem 1.1, …". |
| T26 | "Ritter" without reference; §3 "working report" (F F23, F F17) | **Applied.** "Wassermann [Wa25] (after Ritter)"; §8 defines the working report `reportE.pdf` in the supplement and steps 4/5 as the instruction-file steps; §5.2 names `hom2.py`/`hom2_farkas.py`. |
| T27 | Linter and battery figures inconsistent/opaque (F F8–F9, A F20) | **Applied.** §8 says which linters are disabled where; explains the 24 audited theorem/lemma declarations (besides the 18 bridges), 20 probed + 4 hypothesis-free, 3 of 24 satisfiability-certified and 21 unresolved as a limitation; ablation "needed" means deleting the hypothesis breaks elaboration, not logical necessity. |
| T28 | Labelling: not every numbered item carries a label (F F13, A F22) | **Partially applied.** §7 opening now states the convention: (computation)/(computer-assisted) marks computations, unmarked lemmas/corollaries are prose proofs with the listed Lean arithmetic steps; the statement sheet lists each item's status. |
| T29 | Certification/check-documentation gaps; missing evidence in the review material; Theorem 1.1 not established from the supplied text alone (A F5, F6, F29; F F17) | **Noted, not changed.** The supplement zip (3373 files), its SHA256SUMS, `checks_F.py`, the `prf` records and `cert_spec` certificates are in the deposit; the paper's §7 already says the certificates do not prove the programs correct, and the review prompt did not include the supplement (it is delivered as the deposit). No counterexample was reported. |
| T30 | §2 identification of classes and `Setup` redundancy; checking seats; rupcheck established checker; steps 1–2 controls (F F24–F25, A F29) | **Noted / declined.** `inter_le_one` and `card_point` are redundant/stronger than needed (harmless); an established proof checker is not available for the DRUP format used; the missing trivial-class control for steps 1–2 is already admitted in §7(4). |
| T31 | House-format header line; abstract 252 words; layer jargon (O F8, F F23, A F28) | **Declined for the header line** (the house format checker requires the italic `*Final version, date.*` block with the pin, and the build strips it from the printed PDF); layer numbers are defined in §8; abstract 252 words is within the house range 100–350 (checker PASS). |

All 56 raw findings (29 + 13 + 25 + 7 labels minus overlaps; see the four reports) fall under T1–T31; no finding is left
without a disposition. Recomputed independent checks in the reports (Opus F12 and F13; Argon's Checked list; Astra
F24–F26; Fable's Checked sections) agree with the paper's numbers apart from the items above.

## Round 2 — delta re-review of the revised text (r2), four families concurrently

Frozen revision r2: `PAPER.md` sha256 `b684ce05…`, PDF `01c16e86…`, Lean pin `2573690` (docstring-only change
from r1; battery re-run at the new pin). Same full-remit prompt (`reviews/prompt_full_r2.txt`, sha256 `f9c5e7e6…`)
with a round-1 note; dispatched concurrently at 01:32Z 2026-12-23.

| family | model ref | report | verdict |
|---|---|---|---|
| Astra | `gpt-6.3-astra` (effort high) | `reviews/REVIEW_ASTRA63_R2.md` | major revision |
| Opus | `claude-opus-5-5` (effort low) | `reviews/REVIEW_OPUS55_R2.md` | minor revision |
| Fable | `claude-fable-5-2` (effort medium) | `reviews/REVIEW_FABLE52_R2.md` | minor revision |
| Argon | `gemini-4-argon` | `reviews/REVIEW_FULL_R2_ARGON.md` | accept |

All four reports exist. Round-2 findings, merged and dispositioned (sources A = Astra, O = Opus, F = Fable,
R = Argon):

| # | finding (sources) | disposition |
|---|---|---|
| U1 | Statement sheet `residue_lemma` still says "finite" (R F1, O F6, F F8) | **Applied.** "nonempty A, B". |
| U2 | §2 description of D: the BD→58/49 swap statement contradicts Table 1; D is the derivation of [GMP18] (A F2, F F1, O F8) | **Applied.** The swap sentence is replaced by: "derived class of the Bruen–Drudge class [GMP18]; its numbers n_P and m_π are in Table 1" (no direction claimed; consistent with §1). |
| U3 | CP named by invariants only (A F3, O F7) | **Kept, disclosed.** §2 states no canonical-form comparison with a construction from [CP17] is recorded; Theorem 1.1 concerns the stored representatives. A construction comparison is not in the supplement. |
| U4 | Gate/SCOUT residual errors: C21 wording, C5 without x=25, C10 q², C19 dependency, C24/two machines, "kept as frozen" (A F4, F F9, O F6) | **Applied.** In-place corrections + addendum: C21 "cyclic subgroups", C5 "(at x = 25)", C10 q²−1, C19 deps C16,C17,C18,C2, C24 "workload split over two machines", addendum reworded as amended sheet, draft-key map added; SCOUT §2 heading and Zenodo header corrected. |
| U5 | §3 normaliser generators equation omits λ; random generation not checked (A F5) | **Applied.** Zg = λ g^e Z with λ ∈ F7×; orbits of the subgroup generated by the solutions found, class counts checked against eq. (2) for the full centraliser/normaliser. |
| U6 | §2 converse does not fix the parameter (A F7, F F15) | **Applied.** Explicit sentence after Lemma 2.1: w ≡ x gives the empty class; the size condition |X| = 57x is checked below. |
| U7 | Homology directions/certification documentation gaps (A F9–F10, F14) | **Partially applied.** Integer lift made orbit-constant; orbit rows span the rational space (saturation gives the integral vectors); CP-SAT described as an integer model, not a certificate; second-route counters clarified. The supplement's error-budget derivation was not rewritten (scope; disclosed in §7). |
| U8 | CP-SAT described as exact arithmetic / certifying counts (A F11) | **Applied.** "on an integer model (an exact integer formulation; the solver's internal arithmetic is not a certificate) … gives an independent complete count for the model." |
| U9 | Distribution route: l does not determine p (A F14) | **Applied.** "the line-type counters are fixed to the distribution; the point-type counts remain free variables, quantified existentially by the formula". |
| U10 | DRUP proof-check overclaim in §1/§5.2 (A F15) | **Applied.** §1 and §8 say the refutation of each encoded case after blocking the models found was verified; models and blocking clauses are not certified by the checker (§7). |
| U11 | "work-split redundancy" wording (A F16) | **Applied.** "split over two machines … work-split, not two complete reproductions". |
| U12 | Statement sheet missing hq hypotheses; missing exclusions in "Not formalised" (A F17, F F8) | **Applied.** `q+1 ≠ 0` added to `homology_r_flag`/`involution_two_lines`; "Not formalised" list synced with §8 (ranges, integrality of N, converse parameter, plane instantiation, spread equivalence, 5.1(c) parity, 5.3(b) range, Proposition 3.2). |
| U13 | `homology_two_s` trivial content (A F18, O F4, F F6) | **Kept, disclosed.** §8 and sheet call it a trivial rearrangement (`h.symm`); dropping it would re-pin the tree for no gain; the derivation from pencil identities is listed as prose. |
| U14 | Battery explanation: 24 declarations, ablation, linters (A F20, O F5, F F7) | **Applied in text.** 24 = 21 non-bridge theorem/lemma declarations + 3 bridge definition lemmas; instance arguments not ablated; `[Nonempty A]`, `[Nonempty B]` logically unnecessary; linters disabled per file are named. |
| U15 | Labels of Theorems 4.7/5.6, Proposition 5.4, Corollary 4.8 (F F3) | **Applied.** Labels updated (Lemma 4.3 added to Theorem 4.7; modular equality and Proposition 5.4 added to Theorem 5.6; modular equality to Proposition 5.4; Corollary 4.8 marked computer-assisted). |
| U16 | §6 order 5,7,19 exclusions for x=18,21,24 have no record (F F4, A F22) | **Applied.** "the same lattice files with x = 18, 21, 24 in the supplement; for order 5, d_H = 5 excludes them". |
| U17 | §6 "collineation" too broad (F F5) | **Applied.** "group of collineations". |
| U18 | Gate C19 dependency/key map (A F22, F F9) | **Applied.** C19 deps and draft-key map in the gate addendum. |
| U19 | Abstract phrasing: six types, five, remaining one, last case (O F1, F F11) | **Applied.** Rewritten: the three order-3 types and the involution fixing two skew lines by fixed lines; the fixed-point-free involution by d_H = 2; the homologies of order 2 by counting plus SAT; "unrestricted lattice enumerations are out of reach". |
| U20 | Fixed-point-free involution has no numbered statement (O F2) | **Applied.** Numbered Proposition 3.2 (computation) in §3; Table 2 and the proof of Theorem 1.1 cite it. |
| U21 | §6 "Thus, by Theorem 1.1" non sequitur (O F3, F F5) | **Applied.** Reordered: Theorem 1.1 gives trivial stabiliser; the homology remark is a parenthetical observation. |
| U22 | Lemma 2.2 item numbering ambiguity (F F2) | **Applied.** Added "We refer to these four clauses as Lemma 2.2(i)–(iv)" and changed the referring sentences to (i),(ii),(iii),(iv); equations keep (1)–(4). |
| U23 | Editing artefacts: §7 splice, Table 6 caption, Proof labels, stray dot, "profiles" (F F12) | **Applied.** §7 split into two sentences; caption reworded; `*Proof (How it is obtained).*` and `*Proof (Proof of Theorem 1.1).*` → `*Proof.*`; stray dot removed; "profiles (pairs of histograms)" in §8. |
| U24 | §5 opening "no floating point" vs Farkas vectors found in floating point (F F13) | **Applied.** "no result depends on floating point: the search is integer arithmetic; the Farkas vectors are found in floating point and verified exactly". |
| U25 | Traceability: order-6 run, Table 3 (fplll), PySAT citation, Segre citation, reference order (F F14) | **Applied.** PySAT cited in text and entry reordered, Segre [Seg55] added and cited, Ba26f before Ba26g; Table 3 caption keeps "(fplll)" as record; order-6 run is in the supplement (`sym_q7_r6_*`). |
| U26 | Lemma 5.5 missing case no three collinear; Lemma 4.3; Lemma 2.1 parameter (F F15) | **Applied.** One sentence added to the Lemma 5.5 proof; Lemma 4.3 already states both ω, ω′ have order r; parameter sentence added after Lemma 2.1. |
| U27 | Trusted inputs: rupcheck.c and nauty (F F16) | **Applied.** §7 "what is not checked" adds that the correctness of `rupcheck.c` and nauty's canonical forms is trusted. |
| U28 | Layer 10 bridges / five notions without bridge (F F17) | **Applied in §8 and sheet.** Definitional restatements, not geometric equivalences; five inventory notions have no separate bridge. |
| U29 | Reviewer versions in §8, text postdates reports (F F18) | **Applied.** Reviewer names without version numbers; §8 says the revised text was re-reviewed in round 2; the title block is required by the house format checker and stripped from the PDF (declined to remove). |
| U30 | Review material lacked supplement/triage/deposit (A F1, F F9) | **Noted.** The supplement zip, SHA256SUMS, `checks_F` logs, the 177 proof-check records and the triage file are in the deposit; the review prompt carries the paper, statement sheet, gate, scout and Lean sources only. No counterexample was reported. |
| U31 | Re-checked without issue in round 2 | Confirmed by all four: group order, tables, copy counts, hand proofs, prior-art attribution, arithmetic consistency; Argon verdict "accept"; no mathematical error found in r2. |

The r2 corrections were applied and the final text re-checked in round 3 (below).

## Round 3 (frozen r3 text: PAPER.md `4151fc7a…`, PDF `369f9d06…`, prompt `05389819…`; Lean `2573690`)

Reports: `REVIEW_FULL_R3_ARGON.md` (**accept**), `REVIEW_OPUS55_R3.md` (**minor**), `REVIEW_FABLE52_R3.md` (**minor**), `REVIEW_ASTRA63_R3.md` (**major**). The final text (`PAPER.md` `d5c17dd0…`, PDF `425d5752…`, 25 pp) differs from the reviewed r3 text only by the editorial corrections below, made after the reports arrived; no result, table or Lean pin changed.

- **Argon (accept, no findings):** confirms the gate wording fix; re-checked the paper's statements and the Lean layer, no issue.
- **Opus r3 (minor), applied:** second-stage provenance wording; attribution wording; abstract names BD/D/CP as partly uncertified; reviewer model names removed; "not formalised" additions synced.
- **Astra r3 (major), applied or noted:** added the NNᵀ identity and the 456x equivalence; ω, ω′ wording; integer-lift wording with the divisibility condition; exact rational solve in an integral basis; residual-unsatisfiability wording; "equivalent under G" phrasing for the representatives; hand-proof attributions; gate dependency addendum. **Noted:** review materials still lack the deposit/supplement (see U30); the reviewers' requests for construction-level comparisons of D and CP are met by an explicit "attribution by invariants" caveat, not by new constructions.
- **Fable r3 (minor), applied:** Lemma 2.2 clauses now labelled (i)–(iv) in the statement (patch sentence removed); §8 re-executed-versus-cross-checked list and header wording (supplement verification); order-6 run record named (`sym_q7_r6_*`); §6 x=18,21,24 exclusions given a record and order-5 note; GATE addendum "split over two machines" wording, dependency additions c1/c12/c15/c17/c19, gate_version 2, §8→§9 citations, SCOUT C-lists, "the instruction file" for docx; Proposition 3.2 reworded as a proposition; D attribution caveat; battery text stating that no model of `Setup` is constructed (non-vacuity open) and the 4-vs-3 hypothesis-free counting rule; §8 says layers 12–15 were run on r1/r2 and round 3 on r3; §7/§8 cross-references corrected.
- **Fable r3, noted / not applied:** re-marking all 13 Table 6 pairs and a second mark for the initial run (the caption already states both); Table 3 half-tree markers and node counts for types (4), (2,2) not added; per-statement status labels not added on every lemma (the blanket sentence in §7 and the statement sheet's status list stand); Theorem 4.6 has no separate proof paragraph (its label names the ingredients and Table 4 is its result); reference ordering [Seg55] and "(after Ritter)" left as house format.
- **Final re-check:** `check_paper_format.py --final` 0 failures, 0 warnings (25 pp, abstract 281 words, 25 references, 15 anchors resolve); `namecheck.py` OK; deposit rebuilt from this final text and fresh-unpack checked.

The round-3 corrections were applied and the final text re-checked (above); the task was then handed back for review.


## Post-review update: layer-8b witnesses (2026-12-23, 04:30Z)

After the three review rounds and the hand-back, layer 8 was completed. A new module `PG25/SatWitness.lean` (21 `*_sat` theorems, not audited targets) provides closed full applications of the 21 statements left unresolved by the automated satisfiability search: the 11 statements with a `Setup` binder are instantiated on the point–line geometry of PG(3,2) (`q = 2`, 15 points, 35 lines), the 10 arithmetic statements at small integer values. The battery at new pin `4dc41c5` reports: 24 theorem/lemma declarations, 55/55 mutants, 0 contradictions, ablation 42 needed/0 unused, linter 0 warnings in 6 files, layer 8: 3 SAT-CERTIFIED and 21 unresolved, layer 8b: 21 SAT-BY-WITNESS links, 0 rejected claims; so all 24 statements have Lean-checked jointly satisfiable hypotheses. The harness was corrected in two places so that `*_sat` witness theorems are not mutation targets and the witness module's constructions are not counted in the layer-9 paper-notion inventory (`lc_audit.py.bak_pre8b`, `gapcheck.py.bak_pre8b` kept on the build machine); gate still `PASS (33 declarations, standard axioms only)`, sweep 153 constants. No statement, table or proof of the paper changed; §8 wording and pin were updated.
