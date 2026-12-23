**Verdict: major revision** — I recomputed the group orders, the copy counts from equation (2) and the totals of Tables 1–6 and found no error in the headline numbers, but the Lean correspondence is overstated, the equation references do not resolve, one hand proof miscounts, and several records contradict the text.

Not available to me: the supplement, `records/`, `Check.lean`, the gate script and `tests/tamper.sh`. The checksum, `checks_F.py`, axiom and battery figures are therefore assessed for internal consistency only.

**F1 (major) — §8, Statement sheet, `PG25/Lemmas.lean`.** Several of the "15 mathematical statements" have no mathematical content.
- `homology_two_s` is `h.symm`: its hypothesis `a + b − u − v − N = 2*s` is its conclusion. It is listed as "Lemma 5.3: … the orbit-number formula".
- `involution_parity` (`t = T + 2s ⇒ t − T = 2s`), `homology_r_point` (one `linarith` step) and `transversal_corollary` (a `ring` identity) are rearrangements of their hypotheses.
- Nothing of Lemma 5.3(a), (c), (d), Lemma 5.1(a), (d), the integrality of N, or the range bounds "between 0 and q−1 / q²" of Lemma 4.5 is formalised.

This matters because the title advertises "a Lean 4 core" and §7 says "the hand lemmas of Sections 2, 4 and 5 have a Lean counterpart". Mutation and ablation counts cannot detect vacuity.

Fix: drop `homology_two_s` or replace it by a statement with content. In §8 and the sheet, mark the four items as "arithmetic rearrangement, hypotheses assumed". Add the unformalised parts above to the "not formalised" list. Restrict the §7 sentence to Lemmas 2.1, 5.5, equation (2) and the cores of 4.1 and 4.3.

**F2 (major) — whole paper, equation references.** The text cites "(1)" (pencil identity), "(2)" (copy count), "(3)" (p = ν+μ+c₀) and "(4)" (relations of §4.4), but no display carries a number. The same labels are also the items (1)–(4) of Lemma 2.2. In §4.4 both senses occur within a few lines: "A solution of (4) is discarded" against "Conditions (1), (2) and (4) must have a solution". "Here (3) is a form of (1)" and "by (3)" in the proof of Lemma 4.1 are ambiguous for the same reason. The proofs cannot be followed without guessing. Fix: number the four displays with distinct labels and cite the lemma items as "Lemma 2.2(i)–(iv)".

**F3 (minor) — Lemma 4.5, proof and statement.** The proof says "the other q² fall into orbits of length r" and "the q² lines of σ other than m and the lines on C". Both counts are q²−1: (q²+q+1)−(q+1)−1. The bounds "between 0 and q²" in (b) and (c) should be q²−1. The statement as printed is true but not what the proof establishes, and q² is not even a multiple of r. Fix: replace q² by q²−1 in the proof and in (b), (c).

**F4 (minor) — Gate C3, SCOUT C3.** Both record Lemma 2.2(4) with last term "χ q²(q+1)/2". The paper has χ q²(q+1). The paper is right: for a star and a line through its centre, Σt² = (q+1)q². The signed claim sheet therefore carries a false formula with verdict `EXISTS-FULL`, and `LAYER15_CLAIMS.md` is said to be built "from the signed gate". Fix: correct C3 in an erratum to the gate and say so in §8.

**F5 (minor) — Gate C21, SCOUT C21.** Both keep "|PGL(4,7)| = 2⁹3⁴5²7⁶19". The correct value is 2¹⁰ (2400·342·48·7⁶), as §1 now has. §8 mentions the correction to §1 only. Fix: note the gate erratum alongside F4.

**F6 (minor) — Gate, "relies on" column and front matter.**
- C12 (Theorem 4.7) is said to rely on "C4, C18". Lemma 5.5 is not used there; Lemma 2.2 (C3) and Lemma 4.3 (C8) are.
- C19 (Theorem 5.6) relies on "C13" (Corollary 4.8); it should be C18.
- Front matter still reads `formalization_started_at: null` and `decision: REFRAME`, although a pinned Lean tree exists.
- C22 and C23 cite "§7" and "§8" of the draft; the literature section is now §9.
- The planned names (`transversal_pencils`, `homology_r_divisibility`, `homology_two`) promise geometric lemmas; the cores delivered have other names.
- SCOUT dates the search "00:15–00:25Z" while the gate freezes the claims at 00:16:00. SCOUT says Zenodo "newest 25" in the header and "newest 50" in row 4. The author is "Josh Balde" in SCOUT and "J. Bald" in the references.

Fix: reconcile each.

**F7 (minor) — §8 and header, "two independent machines".** The header says "proof check on two independent machines". §8 says "profile 7 on one and profiles 4, 5, 6, 11 on the other". That is a split of the work: each profile was checked once, on one machine, and nothing was replicated. Fix: write "split over two machines", or run each profile on both.

**F8 (minor) — §8, linter figure.** "linter 0 warnings in 5 files" is reported while the files set `linter.unusedVariables false`, `linter.unusedSectionVars false`, `linter.unreachableTactic false` and `linter.unnecessarySeqFocus false`. Fix: report the count with these linters on, or state that they are disabled.

**F9 (minor) — §8, battery figures.** "contradiction probe … (20 probed ok, 4 hypothesis-free)" and "satisfiability (layer 8) 3 of 24 certified (all hypothesis-free binders)" disagree: 4 hypothesis-free against 3. The base "24" is unexplained beside 15 statements and 33 declarations. That 21 of 24 hypothesis sets are not shown satisfiable should be stated as a limitation, not placed inside a list of passes. Fix: define the 24, reconcile 3 and 4, move the 21 to the limits paragraph.

**F10 (minor) — `Geometry.lean` against Lemma 5.5.** The paper states the lemma for "a projective plane". `quadrangle_of_five` and `quadrangle_of_four` are stated in `Setup`, which requires `card_point : … = q^2+q+1`. A projective plane of order q has q+1 lines on a point and is not a `Setup`. The Lean statement applies to the plane A only as a point subset of the 3-space structure. The proof uses only `uniq_line` and `inter_le_one`. Fix: state it for a linear space with those two axioms, or say in §8 that it is applied to subsets of the ambient structure.

**F11 (minor) — `Lemmas.lean` header and sheet.**
- The module docstring lists "`homology_r_point`, `homology_r_line`, `homology_r_flag` — Lemma 4.5 (a), (b), (c)". No `homology_r_line` exists, and the letters are in the wrong order (point is (c), flag is (a)).
- The sheet row "Lemma 4.3 | `diag_constant`" lacks the "(core)" qualifier that the Lemma 4.1 row has.

Fix: correct both.

**F12 (minor) — §8, "bridges".** `bridge_isCL_iff`, `bridge_nCount` and `bridge_lsumQ` are `Iff.rfl`/`rfl` unfoldings, and the 15 aliases are renamings. Nothing connects `IsCL` (row-space form) to the paper's definition by spreads. The inventory itself says "7 NO-BRIDGE". The equivalence [CL82; Pe91] is also missing from the "not formalised" list. Fix: add it there and describe the module as definitional restatements.

**F13 (minor) — labelling.** The sheet says the paper uses the labels "Lean (abstract form); checked computation; cited; prose". No lemma or corollary (2.1, 4.1, 4.2, 4.3, 4.5, 4.8, 5.1, 5.3, 5.5) carries any of them. The theorems carry a different vocabulary ("computer-assisted", "computation", "Lemma 4.1 and computation"). Fix: label every numbered item with the sheet's vocabulary, for example "Lemma 5.3 (prose; (b) arithmetic only in Lean)".

**F14 (minor) — §7 against §4.4 check (vi).** "The enumerations of Theorem 4.7 were made with one program and one basis each" contradicts "52 of the enumerations … were repeated on a basis reduced with block size 30". Fix: "one program; 52 of them on two bases".

**F15 (minor) — §7(3) against Table 3.** §7 says "three of the four types of order 7 were made with two programs". Table 3 and its caption say "two types were done with fplll first". Table 3 also gives no node counts for types (4) and (2,2), although Theorem 3.1 says all six were rerun with the certified build. Fix: reconcile, and fill in the two node counts.

**F16 (minor) — Table 6 and §5.2, stale state.** The caption marks only 8 rows with ᵖ. The text narrates "For 8 of the pairs … In the completing run … the remaining five" and "rested on … these were proof-checked". §1 and §8 state the final position, 13 of 13. Fix: mark all 13 rows and state the final position once.

**F17 (minor) — untraceable computations.**
- §4.4 check (i): "taken from the run for the elements of order 6". No such run is described anywhere.
- §6: "no class with x∈{18,21,24} is fixed by an element of order 5, 7 or 19 (lattice enumerations)". Theorem 3.1 and Table 3 cover x=25 only.
- §5.2: "For 36 of them no local types remain", and the lists of 43 and 48 types. No program is named and no second check is given. A type lost here would lose classes without disturbing the copy counts.
- Table 2: the values of t are given for five rows only; none for the order-3 row (252, 504, 0).
- §8: "the working report" and "steps 4 and 5" are undefined.

Fix: name the program and record for each, or delete the claim.

**F18 (minor) — Theorem 4.4, "72 … patterns up to the normaliser".** The count 4·(2·10−2)=72 is right for the subgroup that fixes each of L₁, L₂. The normaliser also contains elements exchanging the two lines, since diag(ω,ω,1,1) is projectively g⁻¹. So 72 is not the count "up to the normaliser". This is harmless, because the search is larger than necessary. Fix: "up to the subgroup of the normaliser fixing both lines".

**F19 (minor) — §3, dependence on [partD].** The lattice method rests on [partD, Proposition 2.3, Theorem 3.5, Lemma 2.4], cited as "draft, December 2026" with no locator. SCOUT lists a Zenodo record "25546305 lattice points". Fix: cite the deposited record, or state in §3 which facts are verified independently (integrality and row-space membership of the generators, rank s−1, saturation by Smith normal form).

**F20 (minor) — §2, identification of CP.** "the identification is by these numbers and by the group". Agreement of the n_P, m_π distribution and containment of a group of order 392 do not prove equivalence with the class of [CP17, Theorem 3.9]. Theorem 1.1 is unaffected, since it refers to the supplement's representatives, but the name is. Fix: say "identified by invariants, not by construction", or construct the class from [CP17] and compare canonical forms.

**F21 (minor) — §9.** "the full texts of [Ba26e; Ba26f; Ba26g]" were not checked "for a statement like Lemma 4.1 or Lemma 4.5", and of [Ba26f] "only the abstract was read". These are the author's own notes. The gate rates C6, C8 and C10 `NONE-FOUND` on that basis. Fix: read them and update the verdicts, or downgrade those rows to "not checked against own prior notes".

**F22 (minor) — §6.** "Every one of the six classes is fixed by a homology of order 2 (Table 2). So a seventh class … would have no collineation at all". The conclusion follows from Theorem 1.1, not from the preceding sentence. Fix: delete "So", or reorder.

**F23 (minor) — house format.** The header line "Final version, 2026-12-23. House format of the author's manuscript of 22 December 2026 … layers 14–15 applied" is a version token, a manuscript label and internal pipeline jargon. The citation key "[partD]" and the unexplained "layer 10/12/13" are working labels. §8 "No theorem of Theorem 1.1 is formalised in full" is garbled; presumably "No part of". §3 "used … by Ritter" has no reference. Fix: remove the header line, define or drop the layer numbers, repair the sentence, cite Ritter.

**F24 (informational) — independence wording.** §1 and §7 say "Nothing here has been checked by another person". The header and §8 say "independent full-remit review" by "four independent reviewer families". State explicitly that these reviewers are automated. `rupcheck.c` is a checker "written for this purpose"; an established checker would shrink the trusted base. Steps 1–2 of §5.2 have no trivial-class control; §7(4) admits this.

**F25 (informational) — `Setup`.** The field `inter_le_one` follows from `uniq_line` and is redundant. `card_point` is used only in `pencil_sum_identity`.

**Checked, no issue.**
- (A) Proofs: Lemma 2.1; Lemma 2.2(2), (4) on a star for χ=0, 1; Lemma 4.1 and Corollary 4.2, with |S|=4, 3, 4 for x=25, 24, 18; Lemma 4.3; the algebra of Lemma 4.5(a); Lemma 5.1(c); Lemma 5.3(a)–(d) and N=3; Lemma 5.5.
- (A) Derived conditions: the φ-duality mod 3; the three relations of §4.4 and the counts of 12 of 48 patterns (x=25) and 3 patterns (x=18, 21, 24); n≡4, 5 (mod 8); the 48 pairs and the families F₁–F₃.
- (A)/(D) Group data: the twelve types and their fixed-point and fixed-line counts; s and k in Table 3; |C_G| = 14406, 400, 1 354 752, 33 784 128; |PGL(3,7)| = 5 630 688 and 16 758 conics; the ten orbits on subsets, with 42 harmonic and 28 equianharmonic quadruples.
- (D) Tables:
  - Table 1: point counts sum to 400, Σn_P = 11400, the sets column is correct.
  - Table 2: every copy number equals t·|C_G(g)|/|Stab|, with totals 2940, 32, 1512, 254 016 and 6 636 168 = 4·1 659 042.
  - Table 5: totals correct, and 1080399 − 779836 − 282764 − 10758 − 4172 = 2869.
  - Table 6: all 13 rows satisfy the four histogram equations for both h and g; cases sum to 10 685 (288 for the ᵖ rows), distributions to 403, seconds to about 25 minutes.
  - Trivial-class controls: 32/112, 116/2794, 20/58, 2040.
- (B) `pencil_sum_identity`, `converse_point_sums`, `residue_lemma`, `diag_constant`, `homology_r_flag`, `involution_two_lines`, `conj_fiber_card`, `orbit_fiber_card` and `invariant_copy_count` state what the sheet says. All 15 anchors and 18 bridge declarations are present in the sources.
- (C) §8 arithmetic is consistent: 3373/3372, 28+3+2=33, 15+18=33, 15 anchors, 255+3692 certificates.
- (E) Lemma 2.2 and the modular equality are cited, not claimed. No priority wording goes beyond the search record.
- (F) Abstract of roughly 230 words with no citations; British spelling throughout; no host names; every reference is cited.
- (H) §7 and §8 say that nothing at PG(3,7) and no computation is formalised; the gap is the one in F1 and F12.