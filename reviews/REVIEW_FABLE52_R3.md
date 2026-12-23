**Verdict: minor revision** — I found no mathematical error in the statements, proofs or recomputable numbers, and the visible round-1 corrections are right, but they left residues, and several record, labelling and reproduction-scope claims are inconsistent or unsupported.

`REVIEW_TRIAGE.md` and the supplement were not among the materials, so dispositions and script outputs are judged only from the text supplied.

**F1 (minor) — §8 "Supplement", header line, §7.** "what was not re-run here is listed in §7" points at a list that does not exist; §7 lists what is "not checked", not what was not re-executed. As described, the verification pass re-ran only `sha256sum`, `checks_F.py` (which "tests the stored results against each other") and step 2. Nothing says the lattice enumerations, the order-3 searches, the §5.1 search, the F₃ search, the step-1 linear programmes or the second stage were re-executed. The header's "supplement reproduction" therefore overstates. Fix: add an explicit "re-executed / only cross-checked from stored output" list and word the header accordingly.

**F2 (minor) — GATE addendum, "Renumbering" (round-1 residue).** The addendum still says "the proof check on two independent machines". The paper and row C24 were corrected to a workload "split over two machines (… not two complete reproductions)". Fix: change the addendum wording to match.

**F3 (minor) — Lemma 2.2 (round-1 residue).** The clauses are still printed as "(1)…(4)", colliding with equations (1), (2), (3) and relations (4); the patch sentence "We refer to these four clauses as Lemma 2.2(i)–(iv)" does not remove the duplicate numbers. Fix: label the clauses (i)–(iv) in the statement itself and delete the patch sentence.

**F4 (minor) — §4.4 check (i).** "taken from the run for the elements of order 6" refers to a run that appears nowhere else in the paper. Fix: describe that run and name its record, or take the four copies from a documented source.

**F5 (minor) — §6.** "no class with x∈{18,21,24} is fixed by an element of order 5, 7 or 19 (lattice enumerations)" has no numbered statement, table row or named record; Theorem 3.1 and Table 3 cover x=25 only. For order 5 it already follows from d_H=5 without enumeration. "for some of the pairs (|U|,|V|) for x=21 and x=24" is also unquantified. Fix: add rows or records for these runs and name the pairs done.

**F6 (minor) — status labels.** The statement sheet lists four status labels "used in the paper", but Lemmas 2.1, 4.1, 4.3, 4.5, 5.1, 5.3, 5.5, Corollary 4.2 and equation (2) carry none at the statement; the reader has only the blanket sentence in §7 and the list in §8. Fix: tag each, e.g. "(prose; arithmetic core in Lean, §8)", and for Lemma 5.5 and equation (2) "(Lean, abstract form)".

**F7 (minor) — GATE dependency column.** The column disagrees with the paper's own theorem labels, although the addendum says it was reconciled.
- C12 (Theorem 4.7) omits C2 and C3; the paper's label reads "Lemmas 4.3, 2.2, 2.1, the modular equality".
- C17 (Proposition 5.4) omits C3, C4 and C2: local types use Lemma 2.2(ii),(iv) and the modular equality, and the F₃ second stage uses Lemma 2.1.
- C19 (Theorem 5.6) omits C3 and C4.
- C15 omits C4, which the main run uses (only check (iii) drops it).
- C1 omits C4.

**F8 (minor) — GATE and SCOUT housekeeping after round 1.**
- The addendum says the corrected fields are "marked inline"; no inline marks are visible, and the "frozen" sheet was edited in place, so the original cannot be audited. `gate_version` is still 1. Fix: keep the original rows struck through or in an appendix and bump the version.
- GATE and SCOUT still cite the literature section as "§8" (C1, C23, Gaps, SCOUT §5); it is now §9. SCOUT §5 uses both.
- SCOUT C19 says "steps 1–3" where GATE says "steps 1–2".
- SCOUT §5 calls "C6–C18" hand lemmas, a range that includes computation rows C9, C11–C13, C15 and C17.
- "docx" (C19, C24) is never explained.

**F9 (minor) — §8 "not formalised" list against the statement sheet.** §8 omits items the sheet lists: the second clause of Lemma 5.1(c) (t′≡T mod 2), the range s_{P,m}∈{0,…,3} of Lemma 5.3(b), and Proposition 3.2. Corollary 4.8 is in neither list. The §8 bullet for Lemma 5.1 says "parts (a), (d) and the pattern identity are prose", which hides the unformalised half of (c). Fix: make the two lists identical.

**F10 (minor) — §8 battery figures.**
- "linter 0 warnings" is reported while every module sets `linter.unusedVariables false`, most also `linter.unusedSectionVars false`, and `Copies.lean` `linter.unreachableTactic false`. Say so, or re-run with the linters on.
- "4 hypothesis-free" (contradiction probe) against "3 of 24 certified (all hypothesis-free binders)" (satisfiability) is unreconciled. By my reading at least `mem_lnPts`, `sum_line_point_swap`, the three `Copies` statements and the three bridge lemmas have no propositional hypotheses. State the counting rule.
- No model of `Setup` is constructed, so non-vacuity of `pencil_sum_identity`, `converse_point_sums` and the two quadrangle lemmas is formally open; this is the substance of "21 unresolved". Say it in those words. The arithmetic lemmas have trivial witnesses and could be closed.
- The 18 bridge declarations are `Iff.rfl`, `rfl` and `alias`; counting them among "33 required declarations" adds no content. The paper admits they are restatements; the headline count should be 15.

**F11 (minor) — tables after round 1.**
- Table 6 still marks only 8 pairs with ᵖ although all 13 are now proof-checked; the caption and the "Result" paragraph explain this in two layers. Fix: mark all 13 and use a second mark for "initial run".
- Table 3 uses both "ʰ" and "(half tree)" for the same thing; the elation and order-5 rows carry neither although x=25 runs are said to be halved.
- Table 3 gives "(fplll)" instead of node counts for types (4) and (2,2), although the proof of Theorem 3.1 says all six were re-run with the certified build. Give those counts.

**F12 (minor) — §8 "Review and the later layers".** The text says "the frozen revision was dispatched" to the four reviewers. The present text is a post-review revision; §8 does not say which text layers 12–15 were applied to, or that edits followed. Layer 14 is said to have "corrected the order of PGL(4,7)… in §1", so the reviewed text is not the current one. Fix: state the revision identifier for each layer and record this second round.

**F13 (minor) — §2 "The known classes".** 𝖣 is identified with the derived class of [GMP18] only by its stabiliser order 2352. The caveat given for 𝖢𝖯 ("no canonical-form comparison… is recorded") applies equally to 𝖣 but is not stated. Theorem 1.1 is safe because it refers to the Table 1 representatives; the attributions in the abstract are not. Fix: add the caveat for 𝖣, or construct 𝖣 and 𝖢𝖯 from the papers and compare canonical forms.

**F14 (informational) — Lemma 2.2(iv), GATE C3 (round-1 correction).** The corrected form Σt² = (x−χ)² + q(x−χ) + χq²(q+1) is right: I checked it by hand on a star, both for a line in the class (Σt² = q²(q+1)) and for a line off the centre (Σt² = q+1). The record resolves the earlier "/2" by a numerical test, not by the source, and SCOUT §2 reads [GMo14] "per the series' earlier gates". Fix: quote the published formula verbatim with a page reference so that "EXISTS-FULL" rests on the source.

**F15 (informational) — presentation.**
- §1: "Nothing here has been checked by another person outside the automated verification recorded in §8 (…)" is garbled. Say "No human other than the author has checked any part; the automated checks are in §8."
- Proposition 3.2 is worded as commentary ("The last row of Table 3 belongs to Section 5: …"). State it as a proposition.
- Theorem 4.6 has no proof paragraph; add one line pointing to "Result" and Table 4.
- The abstract runs to about 270 words and uses "d_H" undefined; check against the house limit. It contains no citations.
- §4.4: in the worked example 779836 + 282764 + 10758 + 4172 = 1 077 530 = 1 080 399 − 2869, so test (v) removes nothing there. Say so.
- §8: "admit an abstract finite-formulation" overstates; the integrality and range parts of Lemmas 4.5 and 5.3 also admit one and are not formalised.

**F16 (informational) — §9 and the gate.** The paper claims no priority for [GMo14, Lemma 4] or [GMe14, Theorem 1.1] and uses no "first" wording, so the scope is correct. Two weaknesses remain. The author's own notes [Ba26e; Ba26f; Ba26g] are "not checked" for Lemmas 4.1 and 4.5, and of [Ba26f] "only the abstract was read"; this is cheap to close. The gate search ran 00:16–00:25Z (nine minutes, titles and abstracts); the §8 coverage limits should mention that depth.

**F17 (informational) — references and house format.**
- [Seg55] is out of alphabetical order.
- "(after Ritter)" has no reference.
- Keys are mixed: [partD] against [Ba26x], with letters c and d skipped.
- Check against house rules: the header line "Final version, 2026-12-23. House format of…"; the reviewer model names "Astra, Opus, Fable, Argon"; the software version tokens ("Lean 4.25.0, Mathlib v4.25.0", "version 1.5.3").
- British spelling: no issue found. Every reference is cited and every citation resolves.

**Checked, no issue — (A) mathematics.**
- |PGL(4,7)| = 2¹⁰·3⁴·5²·7⁶·19 = 4 635 182 361 600; the three stabiliser orders; the Table 1 sets column; in every Table 1 row the points sum to 400, Σn_P = 11400 = 456·25, all residues are 4 or 5 mod 8, and the dual equals the complement.
- The twelve types and their fixed-point and fixed-line counts; s, k and rank in Table 3.
- The centraliser orders 14406, 400, 1 354 752 and 33 784 128; every copy number in Table 2 from equation (2), and the totals 2940, 32, 1512, 254 016 and 6 636 168; t = 2400, 4704 and 1225 against element counts in PSL(2,49); 1 659 042 and its three summands.
- Lemma 2.1 and its converse, including that 57x larger-sum lines is equivalent to Σw = 456x.
- Equation (3); Lemma 4.1 (r≥3 is used correctly); Corollary 4.2 and its consequences for x = 18, 21, 24, 25.
- Lemma 4.3; Lemma 4.5 and the claims φ ↦ x−φ and |U|+|V| ≡ 0 (mod 3).
- The pattern counts 72/38, 48/44, 12/10 and 2040.
- Relations (4) and the feasible patterns for x = 25 and for x = 18, 21, 24.
- The trivial-class controls 32, 112, 20, 58, 116 and 2794.
- Lemma 5.1(a)–(d); Lemma 5.3(a)–(d); the 48 pairs and the closure of F₁, F₂, F₃ under duality and complementation.
- All thirteen rows of Table 6 against the four histogram identities for h and g.
- Table 5 column totals; Table 6 sums: cases 10 685, of which 288 are in the eight marked pairs; 403 distributions; 1482 s ≈ 25 min.
- Lemma 5.5; the three pruning inequalities of §3.

**Checked, no issue — (B) Lean statements.** All fifteen declarations say what the statement sheet says. Where §8 abbreviates (see F9), the sheet is the accurate record. The `q+1 ≠ 0` hypotheses are present where a cancellation is used. `homology_two_s` and `involution_parity` are correctly disclosed as rearrangements, and `converse_point_sums` is correctly disclosed as not deriving the parameter. The line anchors in `Lemmas.lean` and `Geometry.lean` and the 208-line length agree with the source as printed. The counts 15+18 = 33, 28+3+2 = 33, 21+3 = 24, eight notions and fifteen anchors are internally consistent.

**Checked, no issue — round-1 corrections.** The following are correct in the current text and introduce no new error:
- the exponent 2¹⁰;
- the conjugacy criterion f(t) ↦ λ⁻⁴f(λt);
- "classes of cyclic subgroups";
- the q²−1 bounds in Lemma 4.5;
- the over-count remarks 72/38 and 48/44;
- "split over two machines" in the paper itself.

The residues are F2, F3, F8 and F11.