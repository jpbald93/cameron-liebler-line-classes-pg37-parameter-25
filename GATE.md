---
paper: PaperPG37X25
gate_version: 2
claims_frozen_at: 2026-12-23T00:16:00Z
prior_art_started_at: 2026-12-23T00:16:30Z
prior_art_finished_at: 2026-12-23T00:25:00Z
formalization_started_at: 2026-12-23T00:40:00Z
decision: REFRAME
---

# GATE — Cameron–Liebler line classes of PG(3,7) with parameter 25 and a non-trivial stabiliser

**Timing disclosure.** Pre-formalisation gate. The draft (`work/grouping/incoming/pg37x25/paper.pdf`,
Draft of 22 December 2026, 21 pp; text `paper.txt`) and its supplement
(`cameron-liebler-PG37-x25-stabiliser-supplement.zip`, 3373 files) predate this gate; no `.lean` file
for this paper existed in `AFM/PaperPG37X25/` before `prior_art_finished_at`. The claim sheet was
transcribed from the paper's numbered statements (Sections 1–8, Tables 1–6) before the verdicts were
written. `formalization_started_at` records the creation of the first `.lean` file (2026-12-23T00:40Z), after `prior_art_finished_at`.

**Scope.** Rows are per numbered statement, computation record and framing claim. The headline
Theorem 1.1 and Theorems 3.1, 4.4, 4.6, 4.7, 5.2, 5.6, Proposition 5.4 are computer-assisted
statements about PG(3,7) and are **not** Lean targets. The two cited identities (Lemma 2.2 = [16,
Lemma 4], the modular equality [15, Thm 1.1]) are `EXISTS-FULL` and enter as explicit citations.
The Lean targets are the paper's own general hand lemmas on an abstract PG(3,q)-like incidence
structure: Lemma 2.1, Lemma 4.1, Corollary 4.2, Lemma 4.3, Lemma 4.5, Lemma 5.1, Lemma 5.3,
Lemma 5.5, eq. (2) (the invariant-copy count), and the elementary arithmetic.

## Claim sheet (frozen at `claims_frozen_at`)

| id | claim (with hypotheses) | lean name (planned) | relies on |
|----|--------------------------|---------------------|-----------|
| C1 | **Theorem 1.1.** Let X be a CL line class of PG(3,7) with x = 25 and non-trivial stabiliser in PGL(4,7). Then X is equivalent under PGL(4,7) to one of BD, D, CP, BD*, D*, CP*. | — (machine content: twelve prime-order types) | C2, C3, C5, C9, C11, C12, C15, C17, C19, C21 |
| C2 | **Lemma 2.1.** For a class X with parameter x and every line l: Σ_{P∈l} n_P = (q+1)x + q(q+1)[l∈X]. Conversely, if w : points → ℤ has every line sum (q+1)x or (q+1)x + q(q+1), the lines of the larger sum form a CL line class. | `pencil_sum_identity`, `converse_point_sums` (planned) | [16], [22], [9] |
| C3 | **Lemma 2.2** ([16, Lemma 4]). For a class and line l with χ = [l∈X], Q a point of l, σ a plane on l, t(Q,σ) the number of lines of X other than l in the pencil of (Q,σ): (1) 0 ≤ t ≤ q; (2) Σ t = (q+1)x + (q²−1)χ; (3) t(Q,σ) = r_Q + c_σ; (4) Σ t(Q,σ)² = (x−χ)² + q(x−χ) + χ q²(q+1). | — (`EXISTS-FULL`; cited as [16]) | published |
| C4 | **Modular equality** ([15, Thm 1.1]). For n = n_P or n = m_π: C(x,2) + n(n−x) ≡ 0 (mod q+1). | — (`EXISTS-FULL`; cited as [15]) | published |
| C5 | **Theorem 3.1** (orders 5, 7, 19). (i) at x = 25, order 19 fixes no class; (ii) order 7 of Jordan type (3,1) fixes 2940 classes (294 each of BD, BD*, D, D*, 882 each of CP, CP*); types (4), (2,2), (2,1,1) fix none; (iii) order 5 fixes 32 (16 BD, 16 BD*). Table 3: s, k, rank, d_H, nodes. | — (machine content: lattice enumerations) | C21, certificate records |
| C6 | **Lemma 4.1.** r ≥ 3 divides q−1, g of order r fixes two skew lines L1, L2 pointwise, X a g-invariant CL line class: the transversals of L1 and L2 in X form a union of full pencils on one side. | `transversal_pencils` (planned) | pencil identity (3) |
| C7 | **Corollary 4.2.** With S the set of centres: (q+1)|S| = x + q([L1∈X] + [L2∈X]); hence x ≡ 0, 1 or 2 (mod q+1). | `transversal_count` (planned) | [16, Lemma 1], C6 |
| C8 | **Lemma 4.3.** r ≥ 3 divides q−1, g conjugate to diag(1,1,ω,ω′) with ω ≠ ω′ of order r; g fixes a line L pointwise and two points E, E′; for a g-invariant class and P ∈ L, a_P = [PE∈X], b_P = [PE′∈X]: a_P − b_P is constant. | `diag_lemma` (planned) | pencil identity (3) |
| C9 | **Theorem 4.4.** No CL class of PG(3,7) with x ∈ {18,21,24,25} is fixed by an element of order 3 fixing two skew lines pointwise (72 patterns, 8/2 enumerated, nodes). | — (machine content) | C6, C7, lattice/casesplit records |
| C10 | **Lemma 4.5.** h a homology of order r ≥ 3 (centre C, axis A). N = (|U|+|V|−x)/(q+1) ∈ ℤ; for every flag (P,m) of A: (a) s_P − [P∈U] + t_m − [m∈V] − N is a multiple of r in [0, q−1]; (b) x − |U| + q t_m − [m∈V] is a multiple of r in [0, q²−1]; (c) x − |V| + q s_P − [P∈U] is a multiple of r in [0, q²−1]. | `homology_r_divisibility` (planned) | pencil identity |
| C11 | **Theorem 4.6.** No CL class of PG(3,7) with x ∈ {18,21,24,25} is fixed by a homology of order 3 (Table 4: pairs, orbits, nodes, classes). | — (machine content) | C10, enumeration records |
| C12 | **Theorem 4.7.** X fixed by an order-3 element with ten fixed points: x = 25 ⇒ X equivalent to BD, BD*, D, D*; x ∈ {18,21,24} ⇒ none. Relations (4) and Table 5. | — (machine content) | C4, C8, enumeration records |
| C13 | **Corollary 4.8.** An x = 25 class fixed by an order-3 element is equivalent to BD, BD*, D, D*; the element has ten fixed points; 1512 classes, 252 BD, 252 BD*, 504 D, 504 D*. | — (assembly) | C9, C11, C12 |
| C14 | **Lemma 5.1.** j an involution fixing two skew lines L1, L2 pointwise; X a j-invariant class with x parameter; e_i, T_ab, t_ab, t′_ab, r_a, c_b: (a) t_ab = r_a + c_b (min r_a = 0); (b) T_ab ≡ t_ab mod 2 and s_ab = (t_ab − T_ab)/2; (c) t′_ab = R_a + C_b − t_ab − e1 − e2, t′_ab ≡ T_ab mod 2; (d) the four formulas for n_{P_a}, m_{α_b}, n_{Q_b}, m_{β_a}. | `involution_two_lines` (planned) | C3, pencil identity |
| C15 | **Theorem 5.2.** For j as in C14: (i) exactly 254 016 classes with x = 25 are fixed by j (14 112 BD, 28 224 D, 84 672 CP and duals); (ii) none with x = 18, 21, 24. | — (machine content: exact search) | C3, C14, C2 |
| C16 | **Lemma 5.3.** Homology of order 2 with centre C and axis A: N = (|U|+|V|−x)/8; (a) the formulas for n_C, m_A, n_P, m_{⟨C,m⟩}; (b) s_{P,m} = (a_P + b_m − [P∈U] − [m∈V] − N)/2 ∈ {0,1,2,3}; (c) N ∈ ℤ, N ≡ |U|+|V| mod 2, P∈U ⇔ a_P ≠ |U| mod 2, m∈V ⇔ b_m ≠ |V| mod 2; (d) the pattern of the line CP. | `homology_two` (planned) | pencil identity, C3 |
| C17 | **Proposition 5.4.** If an x = 25 class is fixed by a homology of order 2 then (n_C, m_A) ∈ {(28,21), (21,28), (36,29), (29,36)}; F2 excluded by exact Farkas certificates, F3 by complete search (one labelling each, no class). | — (machine content) | C16, certificates |
| C18 | **Lemma 5.5.** A set of ≥5 points of a projective plane with no four collinear contains four points no three of which are collinear; so does a set of ≥4 points with no three collinear. | `quadrangle_of_five` (planned) | elementary finite geometry |
| C19 | **Theorem 5.6.** For a homology h of order 2: exactly 6 636 168 classes with x = 25 are fixed by h (100 548 BD, 804 384 D, 2 413 152 CP and duals); steps 1–2, second route (403 distributions), stage 2 (1 659 042 for (28,21)). | — (machine content; proof-check of profiles 4,5,6,7,11) | C16, C17, C18, C2 |
| C20 | **Eq. (2).** For g ∈ G and a class Y: the number of classes equivalent to Y fixed by g is t|C_G(g)|/|Stab(Y)|, t = #{elements of Stab(Y) conjugate to g}. | `invariant_copy_count` (planned) | orbit–stabiliser |
| C21 | **§2 / Table 2.** PGL(4,7) has order 2¹⁰3⁴5²7⁶19; twelve conjugacy classes of cyclic subgroups of prime order (fixed points, fixed lines as in Table 2); stabiliser orders 117600, 2352, 784; numbers of invariant copies (Table 2) match eq. (2). | — (exact computations `conjclasses.py`, `copycount.py`) | [8], [17], [10] |
| C22 | **§7 verification record.** Exact checking of every class; copy numbers; SNF and interval certificates; trivial controls; identities tested; redundant tests; order-2 checks; what is not checked. | — (audited in layers 10–15) | supplement |
| C23 | **§8 literature and priority.** Not found: a classification under a symmetry assumption, a count, a stabiliser bound, the order 784; relations to [3,4,5,15,16]. | — (prior-art framing; audit row) | `SCOUT.md` |
| C24 | **Supplement / proof check.** `checks_F.py --hom2` ALL CHECKS PASSED; profiles 4, 5, 6, 7, 11 of step 2 proof-checked (13/13). | — (proof-check workload split over two machines) | supplement + the instruction file |
| C25 | **Table 1.** The six classes: |Stab| 117600, 2352, 784 (twice each); n_P, m_π value-numbers; sets 39 414 816, 1 970 740 800, 5 912 222 400; duality/complement pairs. | — (computed records) | [8], [17], [10], `checks_F.py` |

## Verdicts

| id | verdict | locator | consequence |
|----|---------|---------|-------------|
| C1 | `NONE-FOUND` | arXiv 33 entries (00:16Z 2026-12-23, no PG(3,7) x = 25 classification); zbMATH 51 records; OpenAlex 21 works since 2026-11-01; Zenodo 12 relevant records (all the author's); GitHub Lean code 0; paper §8 (21–22 Dec 2026). **Gap:** paywalled issues via indexing; private manuscripts | headline claim, subject to §8's limits; no unqualified first-ness wording beyond the search record |
| C2 | `EXISTS-PARTIAL` | the line-count identity is classical [16]; the converse is the row-space characterisation [9, 22]; same counting system in the series' PG37X18/PG37D; no earlier formalisation located | formalise as an abstract lemma; cite, claim no priority |
| C3 | `EXISTS-FULL` | **Gavrilyuk–Mogilnykh, Des. Codes Cryptogr. 73 (2014), Lemma 4** — the four identities, cited as [16] | cited as published; tested, not proved again; no first-ness |
| C4 | `EXISTS-FULL` | **Gavrilyuk–Metsch, JCTA 127 (2014), Theorem 1.1** — the modular equality, cited as [15] | cited as published; tested, not proved again |
| C5 | `NONE-FOUND` | no published list; parts by hand in the author's [3, 4] as §3 states | reproduce the enumerations; no claim over [3, 4] |
| C6 | `NONE-FOUND` | no source read; [5] has an affine analogue of C7 only | formalise on the abstract structure; the paper's own lemma |
| C7 | `EXISTS-PARTIAL` | affine analogue in [5] (abstract read); projective statement not located | cite [5] and [16, Lemma 1]; formalise; no first-ness |
| C8 | `NONE-FOUND` | no source read | formalise; the paper's own |
| C9 | `NONE-FOUND` | computation | reproduce; no claim |
| C10 | `NONE-FOUND` | related identities in [3, 4] not this lemma | formalise; the paper's own |
| C11 | `NONE-FOUND` | computation | reproduce |
| C12 | `NONE-FOUND` | computation; inputs [15], [16] | reproduce |
| C13 | `NONE-FOUND` | assembly of C9, C11, C12 | no separate claim |
| C14 | `NONE-FOUND` | no source read | formalise; the paper's own |
| C15 | `NONE-FOUND` | computation | reproduce |
| C16 | `NONE-FOUND` | no source read | formalise; the paper's own |
| C17 | `NONE-FOUND` | computation | reproduce the certificates |
| C18 | `EXISTS-PARTIAL` | elementary finite geometry (folklore); no source located | formalise; claim no priority |
| C19 | `NONE-FOUND` | computation; proof check of 5 open profiles done in this task | reproduce on two machines (work split) |
| C20 | `EXISTS-PARTIAL` | elementary orbit–stabiliser counting (folklore) | formalise the abstract count; cite no one |
| C21 | `EXISTS-PARTIAL` | semisimple/unipotent classification folklore; tables computed | computed records; cite [8, 17, 10] for the classes |
| C22 | `NONE-FOUND` | own verification record | audit in layers 10–15 |
| C23 | `EXISTS-PARTIAL` | own search 2026-12-23 agrees with §8; cited notes [3,4,5] not read in full | keep §9's coverage limits; no first-ness sentence beyond the search |
| C24 | `NONE-FOUND` | own computation | reproduce; report both machines' records of the split |
| C25 | `EXISTS-PARTIAL` | BD [8], D [17], CP [10, Thm 3.9]; numbers computed here | cite the constructions; report the computed numbers |

No headline row is `EXISTS-FULL`. The two `EXISTS-FULL` rows are published identities (C3, C4)
that the paper cites as [16], [15] and only tests; `EXISTS-PARTIAL` rows carry a named gap.

## Decision: `REFRAME`

C3 and C4 are `EXISTS-FULL` published results and are restated as explicit citations (instance
claims: Lemma 2.2 = [16, Lemma 4], modular equality = [15, Theorem 1.1]) — no first-ness language.
Every other row is `NONE-FOUND` or `EXISTS-PARTIAL` with a named gap. Formalisation of the abstract
hand lemmas (C2, C6, C7, C8, C10, C14, C16, C18, C20) may start; C1, C5, C9, C11–C13, C15, C17,
C19, C21, C24, C25 are machine content and are not Lean targets.

## Gaps of this search

- Paywalled 2025–2026 journal issues via zbMATH indexing only.
- Private or unindexed manuscripts cannot be excluded.
- The author's notes [3,4,5] were not re-read in full here (the paper's §8 says the same of its own
  search).
- Mathlib was not re-queried at the pin here; the author's §8 reports no file with the name at
  commit e533319 (22 December 2026) and the series' CL7 scout found none.
- Timebox: the search ran 00:16–00:25Z (within the 90-minute timebox); sources listed in SCOUT.md §0.

## Reconciliation addendum (2026-12-23, after layer 14 and the r1 reviews)

**Amended 2026-12-23.** The claim sheet above is the frozen transcription with the corrections listed below made
in place (the original frozen text differed only in the fields named here); the verdicts and decision are unchanged:

- **C3.** The fourth pattern identity is `Σ t(Q,σ)² = (x−χ)² + q(x−χ) + χ q²(q+1)` (no factor 1/2). The
  paper's formula is correct and is the one tested by `pattern_identity.py` (it passes on the six known classes
  and three trivial classes, all 2850 lines; `checks_F.py --hom2` PASS); the earlier `/2` in this record was a
  transcription slip.
- **C21.** `|PGL(4,7)| = 2¹⁰ 3⁴ 5² 7⁶ 19 = 4 635 182 361 600` (not 2⁹; the Table 1 sets column already used
  the correct order) and the twelve types are classes of cyclic subgroups of prime order (equivalently elements up
  to conjugacy and powers), not conjugacy classes of elements. **C5** takes `x = 25`; **C10** has the bounds
  `q²−1`; **C24** records the proof-check workload as split over two machines (not two complete reproductions). The paper's §2 criterion is written as
  `f(t) ↦ λ⁻⁴ f(λ t)` on monic characteristic polynomials.
- **Dependencies.** C12 relies on C8 (Lemma 4.3, the diagonal lemma), not on C18; C19 relies on C16, C17, C18, C2 (C13 removed), and its proof also uses the pattern and modular identities (C3, C4); C12 also uses C3 and C2. The lists are selective. C5 covers the fixed-point-free involution row (Proposition 3.2 in the paper). C1 relies on the listed computation rows and also on C4; C15 also uses C4; C17 also uses C2, C3, C4; C19 also uses C2, C3, C4; C12 also uses C2, C3. The dependency column is selective; these additions make it complete for the main dependencies.
- **Renumbering.** In the final paper the author's §8 "Literature searched" is §9 "Prior art: literature
  searched" and a new §8 "Verification" records the gate, the supplement reproduction, the proof check on two
  independent machines, the Lean core and layers 10–15.
- **Lean names.** The planned names in the claim sheet (`pencil_sum_identity`, `converse_point_sums`, ...) were
  realised in `PG25`; the exact declarations and line anchors are in `STATEMENT_SHEET.md` at the pin.

- **Key map (draft keys of the frozen sheet to the final paper's references).** [16] = [GMo14]; [15] = [GMe14];
  [3] = [Ba26e]; [4] = [Ba26g]; [5] = [Ba26f]; [8] = [BD99]; [10] = [CP17]; [17] = [GMP18]; [14] = [GMa18];
  [19] = [Ih24]; [9, 22] = [CL82, Pe91]. The draft's numeric citations were converted to the keyed references.
- **Format of the claim sheet.** The frozen transcription is kept in this file with the corrected fields listed in
  this addendum marked inline; the original transcription differed only in C3, C5, C10, C12, C19, C21 and C24 (and the selective dependency note on C1).
