**Verdict: minor revision.** The mathematics, the equation-(2) arithmetic and the table totals check out, and the round-1 corrections introduced no new error; the remaining problems are presentation, Lean-record and verification-record inaccuracies.

**Round-1 corrections, checked explicitly.**
- **Order of PGL(4,7).** q⁶(q²−1)(q³−1)(q⁴−1) = 4 635 182 361 600 = 2¹⁰3⁴5²7⁶19. This now agrees with Table 1's sets column: 39 414 816·117600 = 1 970 740 800·2352 = 5 912 222 400·784 = |G|.
- **Conjugacy criterion.** The criterion f(t) ↦ λ⁻⁴f(λt) is the characteristic polynomial of λ⁻¹g, which is correct.
- **Fourth pattern identity.** The paper gives χq²(q+1), which is correct.
- **Normaliser and centraliser asides.** The over-count remarks in §4.2, §4.4 and §5.1 are arithmetically correct:
  - §4.2: 4·(2·10−2) = 72 patterns, and 38 under the full normaliser.
  - §4.4: 4·12 = 48 patterns, 44 under the full normaliser, 10 feasible.
  - §5.1: |C_G(j)| = 2·|GL(2,7)|²/6 = 1 354 752 includes the swap of the two lines.
- **No new error found.** None of these corrections introduced one. Residual record inconsistencies are listed below (F5, F6).

**Arithmetic re-checked; no issue.**
- **Equation (2).** The copy counts follow from (2) for every row of Table 2:
  - order 7: 2400·14406/117600 = 294, 48·14406/2352 = 294, 48·14406/784 = 882;
  - order 5: 4704·400/117600 = 16;
  - involutions: 1225/49/49 with |C| = 1 354 752;
  - homologies of order 2: 350/56/56 with |C| = |GL(3,7)| = 33 784 128.
- **Table totals.**
  - Table 2 row totals add up.
  - Table 5: 2 764 966 / 7854 / 676 / ≈2.8·10⁹; the breakdown 1 080 399 − 779 836 − 282 764 − 10 758 − 4172 = 2869 is correct.
  - Table 6: the cases sum to 10 685; the ᵖ rows sum to 288; the times sum to 1482 s ≈ 25 min; the distributions sum to 403.
  - Table 4: the φ splits add up.
- **Table 1.**
  - The n_P and m_π sums are 11 400 in every row.
  - All values are ≡4 or 5 mod 8.
  - Each dual equals the complement.
- **Histograms.** The step-1 identities hold for the histogram rows tested (rows 0 and 12).
- **Lattice dimensions.** The orbit counts s and k in Table 3 and the ranks 143 = 65+78 and 171 = 114+57 are consistent.
- **Second stage.** 1 659 042 = 3·16758 + 3·134064 + 3·402192, and ×4 = 6 636 168.
- **Pair counts in §5.2.** The 48 pairs (|U|,|V|) are correct (2·24 with i+j odd), and so is the parity argument of Lemma 5.3(c).

**Findings**

**F1 (minor) — Abstract.** The case count is incoherent:
- It says "For the six types of elements of order 2 and 3 the enumerations are out of reach; five are settled by an argument on the fixed lines and the remaining one, an involution without fixed points, by … d_H=2", and then "The last case, the homologies of order 2, is reduced by counting arguments…".
- The homologies of order 2 are not settled by a fixed-line argument but by counting plus SAT, so they cannot be both among the "five" and a further "last case".
- For the fixed-point-free involution no enumeration is attempted, so "out of reach" does not apply to it.
- Fix: say that three order-3 types and the two-skew-lines involution are settled via fixed lines, the fixed-point-free involution by d_H = 2, and the homologies of order 2 by counting plus SAT.

**F2 (minor) — §3 last paragraph, Table 2, proof of Theorem 1.1.** The statement that a fixed-point-free involution fixes no class with odd x has no numbered statement or label.
- It is cited as "Section 3" in Table 2 and in the proof of Theorem 1.1.
- Every other case of the proof cites a numbered, labelled result.
- Fix: make it a numbered item, e.g. "Proposition 3.2 (computation: Smith normal form, d_H = 2; also [Ba26e])", and cite it by number.

**F3 (minor) — §6, second paragraph.** "Every one of the six classes is fixed by a homology of order 2 (Table 2). Thus, by Theorem 1.1, a seventh class … would have no collineation at all" is a non sequitur. The conclusion follows from Theorem 1.1 alone; the homology remark plays no role. Fix: delete "Thus" and the first sentence, or rephrase as two separate observations.

**F4 (minor) — §8 and Lean `Lemmas.lean`.** The formalisation is described as covering Lemma 5.3(b), Lemma 5.1(b) and Corollary 4.2, but three declarations have essentially no content:
- `homology_two_s` is literally `h.symm`: the hypothesis restated.
- `involution_parity` and `transversal_corollary` are one-line ring/omega rewrites.
- Listing them as formalising Lemma 5.3(b), 5.1(b) and 4.2 overstates the Lean coverage, even with the "arithmetic step only" tag.
- Fix: label them "trivial rearrangement (no mathematical content formalised)", or drop them from the list of formalised items.

**F5 (minor) — §8 battery figures.** Two battery figures do not match the pinned sources:
- **Declaration count.** The figure "of the 24 theorem/lemma declarations audited besides the bridge module" does not match the pinned files. Outside `Bridge.lean` there are 21 `theorem`/`lemma` declarations: 6 in Basic, 10 in Lemmas, 2 in Geometry, 3 in Copies.
- **Unused hypotheses.** "hypothesis ablation … 0 unused" is doubtful. `residue_lemma` carries `[Nonempty A] [Nonempty B]`, which the proof by contradiction never uses.
- Fix: reconcile the count with the records or correct it, and either state that instance arguments were excluded from the ablation or report these two as unused.

**F6 (minor) — Statement sheet, gate, scout.** Several records contradict each other or the paper:
- **`residue_lemma` hypotheses.** The statement-sheet row says "for finite nonempty `A, B`", while its header and the Lean code have no finiteness hypothesis.
- **Lemma 4.5 ranges.** Gate row C10 still gives the ranges of (b) and (c) as "[0, q²]", while the paper (correctly) has q²−1. The addendum's claim that the rows "were also fixed in place" is therefore incomplete.
- **Dependencies.** Row C19 lists a dependency on C13 (the order-3 corollary), which is unrelated to the order-2 homologies.
- **Two machines.** Gate C24 and C19 and Scout C24 say the proof check was "reproduced … on two independent machines". §8 correctly says it was "work-split redundancy, not two complete reproductions".
- Fix: correct all four statements so that they match the paper.

**F7 (informational) — §2, identification of CP.** The class is identified as CP only by its n_P/m_π numbers and its group; no independent construction from [CP17] is compared. This is disclosed and does not affect Theorem 1.1, which is about the supplied representatives. Still, the name "CP" is an attribution, not a verified fact. Fix: optionally add a canonical-form comparison with a class constructed directly from [CP17, Theorem 3.9].

**F8 (minor) — §2, description of D.** "exchanging the 49 lines on a point outside a plane on it with the 49 lines of the plane off the point" is garbled: it is unclear which point and plane, and how they relate to the quadric. Fix: state the derivation precisely, e.g. a point P of the quadric, a plane π through a tangent line but not through P, and the exact two line sets exchanged.

**F9 (minor) — House format.** The header still carries tokens the rules exclude:
- "Final version, 2026-12-23" is a version/draft token.
- §8 names reviewer models ("Astra 6.3, Opus 5.5, Fable 5.2, Argon") with version numbers.
- The reference list puts [Ba26g] before [Ba26f].
- Fix: drop "Final version", give reviewer identities without version tokens (or move them to the records), and order the references consistently.

**Remit categories with no issue**
- **Lemmas 2.1, 4.1–4.5, 5.1, 5.3, 5.5 and equation (2):** proofs re-derived (pencil counts, residue arguments, ranges q−1 and q²−1, the parity argument in 5.3(c), the polarity map φ ↦ x−φ mod 3). No issue.
- **Lean ↔ paper:** `pencil_sum_identity`, `converse_point_sums` (parameter not derived, disclosed), `diag_constant`, `homology_r_point`/`homology_r_flag`, `involution_two_lines`, `quadrangle_of_five`/`quadrangle_of_four`, the three copy-count lemmas and the 18 bridges match their descriptions; the "not formalised" list is complete. No issue beyond F4–F6.
- **Prior art:** [GMo14] and [GMe14] are cited, not claimed; there is no priority wording beyond the search record; §9 is scoped with its gaps. No issue.
- **Computational coherence:** case counts, proof-check coverage (288 → 10 685), the 403-distribution route and the second-stage counts are consistent across §5, §7 and §8. No issue.
- **Interpretation gap:** §7 and §8 state plainly that no PG(3,7) object, no computational theorem and no part of Theorem 1.1 is formalised. No issue.