# SCOUT — prior-art search for PaperPG37X25

Cameron–Liebler line classes of PG(3,7) with parameter 25 and a non-trivial stabiliser
(Joshua Bald, draft of 22 December 2026, `cameron-liebler-PG37-x25-nontrivial-stabiliser.pdf`;
supplement `cameron-liebler-PG37-x25-stabiliser-supplement.zip`, 3373 files, SHA256SUMS verified;
task #54, `AFM/PaperPG37X25/`).

**Date:** 2026-12-23, 00:16–00:25Z. **Tools:** arXiv API (`export.arxiv.org`, all-fields
`Cameron-Liebler`, newest 100 → 33 entries, 2012–2026), zbMATH Open API (`api.zbmath.org`,
`Cameron-Liebler`, 51 records, fresh), OpenAlex API (`api.openalex.org`, `Cameron-Liebler` from
2026-11-01 → 21 works; `Cameron-Liebler line classes PG(3,7) parameter 25` → 7 works), Zenodo API
(`zenodo.org/api/records`, `Cameron-Liebler`, newest 50 → 12 relevant records, all the author's),
GitHub (`gh api search/code` `"Cameron-Liebler" language:Lean` → 0; repository search → 1),
the author's own survey of the literature (§8 of the paper: arXiv, OpenAlex, GitHub, Mathlib,
Zenodo on 21–22 December 2026), and the series' earlier scouts
(`AFM/PaperPG37X18/SCOUT.md`, `AFM/PaperCL7/SCOUT.md`, `AFM/PaperD_lattice/SCOUT.md`) which
already cover the same objects and the same classical references.

**Timing.** Pre-formalisation gate. No `.lean` file for this paper exists in the workspace before
the gate (`AFM/PaperPG37X25/lean/` is created after `prior_art_finished_at`). The draft and
supplement predate the gate; the claim sheet was transcribed from the paper's numbered items and
frozen before the verdicts were written.

## 0. Dated log

| # | what | command / URL | result |
|---|------|---------------|--------|
| 1 | arXiv API, all fields, `Cameron-Liebler`, newest 100 | `https://export.arxiv.org/api/query?search_query=all:%22Cameron-Liebler%22&max_results=100&sortBy=submittedDate&sortOrder=descending` | 33 entries, 2012-06 → 2026-08. Titles/abstracts grep for `PG(3,7)` / `stabil` / `parameter 25` / `x = 25`: one spurious hit (`Contextuality in the n-qubit Pauli group`), no paper on the x = 25 classification or on stabilisers at q = 7. Newest CL items: 2503.08260 (CL sets of generators, Q⁺(5,q)), 2411.16288 (survey). |
| 2 | zbMATH Open API, `Cameron-Liebler`, 51 records (fresh 2026-12-23) | `https://api.zbmath.org/v1/document/_search?search_string=Cameron-Liebler&results_per_page=100` | 51 records, titles read. 2024–2026: non-existence for k-sets (2025), Hb survey (2024), Klein quadric (2026), degree-2 Grassmann functions (2023), contextuality (2026), regular ovoids (2025). None on a classification of PG(3,7) line classes with x = 25, or on their stabilisers. |
| 3 | OpenAlex, records since 2026-11-01 and query "PG(3,7) parameter 25" | `api.openalex.org/works?filter=from_publication_date:2026-11-01&search=Cameron-Liebler` (21), `…?search=Cameron-Liebler%20line%20classes%20PG(3%2C7)%20parameter%2025` (7) | all CL records are the author's Zenodo notes (24810796, 25297489, 25311243, 25464395, 25496740, 25502935, 24992507, 24793066, 25171313, 25171193, 24786627, 24850931), the survey and one arXiv preprint; no earlier classification with x = 25 at q = 7. |
| 4 | Zenodo API, `Cameron-Liebler`, newest 50 | `https://zenodo.org/api/records?q=%22Cameron-Liebler%22&size=50&sort=newest` | 12 relevant records, all by the author (including the series' own generators: 25546305 lattice points; 25534366 affine AG(3,9) x = 36; 25502936 / 25496741 collineations; 25464396 affine collineations; 25311305 PG(n,11); 25297490 PG(3,7) x = 18; 25093408 PG(n,7)/PG(n,8); 25171314 affine two-intersection sets; 24793066 (q²−1)/2; 24850931 / 24786627 two-intersection sets). No third-party work on q = 7, x = 25. |
| 5 | GitHub code search, Lean and all languages | `gh api search/code?q="Cameron-Liebler" language:Lean` → 0; repo search `Cameron-Liebler stabiliser PG(3,7)` → 1 (the author's own) | no Lean/Isabelle/Coq development of Cameron–Liebler classes located (same finding as `AFM/PaperCL7/SCOUT.md` row 8). |
| 6 | Paper §8 literature statement (the author's search 21–22 December 2026) | read in the PDF | arXiv (2 searches on 22 Dec), OpenAlex (11 records since 15 Nov), GitHub, Mathlib (commit `e533319`, no file), Zenodo (11 records, all the author's): no list of the x = 25 classes under a symmetry assumption, no statement on their number, no bound on the stabiliser of a further class, no stabiliser order 784 for the Cossidente–Pavese class. |
| 7 | Classical references cited by the paper | abstracts/full texts per the series' earlier gates and [GM14], [GM16] as recorded in `AFM/PaperPG37X18/SCOUT.md` | [16] Gavrilyuk–Mogilnykh, Des. Codes Cryptogr. 73 (2014) 969–982: Lemma 4 (the pattern identities); [15] Gavrilyuk–Metsch, JCTA 127 (2014) 224–242, Thm 1.1 (modular equality); [14] Gavrilyuk–Matkin, JCD 26 (2018): PG(3,5) and the q = 7 frontier; [8] Bruen–Drudge; [17] Gavrilyuk–Matkin–Penttila (derivation); [10] Cossidente–Pavese (arXiv:1707.01878, x = (q²+1)/2, q = 7 CF class); [19] Ihringer survey. |
| 8 | The series' own prior gates | `AFM/PaperPG37X18/GATE.md`, `SCOUT.md`; `AFM/PaperD_lattice/GATE.md`; `AFM/PaperCL7/SCOUT.md` | PG37X18 excludes x = 18 at q = 7; CL7 proves trivial stabiliser for x ∈ {18,21,24}; PaperD treats the lattice-point formulation (the method [6] of §3). None states the x = 25 non-trivial-stabiliser classification. |

## 1. Verdict rows (frozen claim sheet numbering, `GATE.md`)

| id | claim | verdict | locator / gap |
|----|-------|---------|----------------|
| C1 | **Theorem 1.1.** A CL line class of PG(3,7) with x = 25 whose stabiliser in PGL(4,7) is not trivial is equivalent to BD, D, CP, BD*, D*, CP*. | `NONE-FOUND` | arXiv 33 entries, zbMATH 51, OpenAlex 21, Zenodo 12 relevant — none; paper §8 (21–22 Dec 2026); no paper in the series states it. Gap: paywalled 2025–26 issues through indexing; private manuscripts cannot be excluded. |
| C2 | **Lemma 2.1.** For a class X with parameter x: Σ_{P∈l} n_P = (q+1)x + q(q+1)[l∈X] for every line l; conversely, if w : points → Z has line sums (q+1)x or (q+1)x + q(q+1), the lines of the larger sum form a CL class. | `EXISTS-PARTIAL` | the first sentence is the classical line-count identity [16] (and the series' PG37X18/PG37D counting system); the converse is the standard row-space characterisation ([9, 22]) — elementary, no priority claimed |
| C3 | **Lemma 2.2** (= [16, Lemma 4]). Pattern of a line: (1) 0 ≤ t(Q,σ) ≤ q, (2) Σ t = (q+1)x + (q²−1)χ, (3) t(Q,σ) = r_Q + c_σ, (4) Σ t(Q,σ)² = (x−χ)² + q(x−χ) + χ q²(q+1). | `EXISTS-FULL` | Gavrilyuk–Mogilnykh, Des. Codes Cryptogr. 73 (2014), Lemma 4 — published, cited as [16]; tested on the six classes and three trivial ones (`pattern_identity.py`) |
| C4 | **Modular equality** ([15, Thm 1.1]): C(x,2) + n(n−x) ≡ 0 (mod q+1), for n = n_P or m_π. | `EXISTS-FULL` | Gavrilyuk–Metsch, JCTA 127 (2014), Theorem 1.1 — published, cited as [15]; test in `pattern_identity.py` |
| C5 | **Theorem 3.1** (order 19, 7, 5: lattice enumerations; Table 3 numbers; rank, d_H, nodes). | `NONE-FOUND` | no published enumeration with these numbers; parts by hand in the author's [3, 4] (elations, order 7 types (4),(2,2), order 19) as §3 says; must be reproduced here |
| C6 | **Lemma 4.1.** r ≥ 3 | q−1, g of order r fixing two skew lines pointwise, X g-invariant class ⇒ the transversals in X form a union of full pencils on one side. | `NONE-FOUND` | no source read states it; §9 says for affine classes a statement like Cor. 4.2 is in [5] (abstract only read) |
| C7 | **Corollary 4.2.** (q+1)|S| = x + q([L1∈X] + [L2∈X]); x ≡ 0, 1 or 2 (mod q+1). | `EXISTS-PARTIAL` | affine analogue in [5] (abstract); projective statement and the count not located in a source read |
| C8 | **Lemma 4.3.** r ≥ 3, g conjugate to diag(1,1,ω,ω′): a_P − b_P is constant. | `NONE-FOUND` | no source read states it |
| C9 | **Theorem 4.4** (order 3 fixing two skew lines: no class for x ∈ {18,21,24,25}; 72 patterns, nodes). | `NONE-FOUND` | no source; computation |
| C10 | **Lemma 4.5.** Homology of order r ≥ 3: N = (|U|+|V|−x)/(q+1) ∈ Z and (a), (b), (c). | `NONE-FOUND` | related identities in [3, 4] but not this lemma as stated |
| C11 | **Theorem 4.6** (homologies of order 3: none; Table 4). | `NONE-FOUND` | computation; no published list |
| C12 | **Theorem 4.7** (order 3 with ten fixed points: x = 25 → BD, BD*, D, D*; 1512; Table 5). | `NONE-FOUND` | computation; [16, Lemma 4] and [15, Thm 1.1] are the cited inputs |
| C13 | **Corollary 4.8.** x = 25 fixed by an order-3 element ⇒ equivalent to BD, BD*, D, D*; 1512 classes, counts 252/252/504/504. | `NONE-FOUND` | assembly of Thms 4.4, 4.6, 4.7 |
| C14 | **Lemma 5.1.** Involution fixing two skew lines: (a)–(d) for t_ab, t′_ab, n_{P_a}, m_{α_b}. | `NONE-FOUND` | no source read states it |
| C15 | **Theorem 5.2** (involution fixing two skew lines: 254 016 classes with x = 25, the predicted numbers; none for 18, 21, 24). | `NONE-FOUND` | computation; identities [16, Lemma 4] used |
| C16 | **Lemma 5.3.** Homology of order 2: (a)–(d), N = (|U|+|V|−x)/8, local types. | `NONE-FOUND` | no source read states it |
| C17 | **Proposition 5.4.** x = 25 fixed by a homology of order 2 ⇒ (n_C, m_A) ∈ {(28,21), (21,28), (36,29), (29,36)}; F2 excluded by exact Farkas certificates; F3 by complete search. | `NONE-FOUND` | computation |
| C18 | **Lemma 5.5.** ≥5 points of a projective plane with no four collinear contain a quadrangle; likewise ≥4 with no three collinear. | `EXISTS-PARTIAL` | elementary finite geometry (folklore); no specific source located in the searches; not claimed |
| C19 | **Theorem 5.6.** Homology of order 2: 6 636 168 classes with x = 25 fixed (100 548 BD, 804 384 D, 2 413 152 CP and duals); steps 1–2, second route (403 distributions), stage 2 (1 659 042 for (28,21)). | `NONE-FOUND` | computation; proof-check of step 2 for profiles 4,5,6,7,11 in this task (the instruction file) |
| C20 | **Eq. (2).** Number of classes equivalent to Y fixed by g is t|C_G(g)|/|Stab(Y)|, t = # elements of Stab(Y) conjugate to g. | `EXISTS-PARTIAL` | elementary orbit–stabiliser counting (folklore); applied by `copycount.py` |
| C21 | **§2 element types; Table 2 copy numbers.** Twelve classes of cyclic subgroups of prime order of PGL(4,7) (fixed points, fixed lines); |PGL(4,7)| = 2¹⁰3⁴5²7⁶19; stabiliser orders 117600, 2352, 784; numbers of invariant copies. | `EXISTS-PARTIAL` | semisimple/unipotent Jordan-classification folklore; the tables are computed by `conjclasses.py` and `copycount.py`; §9 says a bound on stabilisers was not found |
| C22 | **§7 "what was checked and what was not".** Every class verified exactly; numbers of copies match; lattices SNF-certified and pruning interval-certified; trivial-class controls; identities tested; redundant tests; homologies of order 2 route checks; list of what is not checked. | `NONE-FOUND` | the paper's own verification record; audited in layers 10–15 |
| C23 | **§8 literature and priority paragraph.** Not found: any list under a symmetry assumption, any number of x = 25 classes, a stabiliser bound, the order 784 of CP; relations to [3,4,5,15,16]. | `EXISTS-PARTIAL` | own search 2026-12-23 agrees with §8 (rows 1–6); cited items taken as printed |
| C24 | **Supplement / the instruction file proof check.** Profiles 4, 5, 6, 7, 11 of step 2; 13 of 13 proof-checked; `checks_F.py --hom2` ALL CHECKS PASSED. | `NONE-FOUND` | the paper's own computation; proof-check workload split over two machines per the the instruction file |
| C25 | **Table 1.** The six classes BD, BD*, D, D*, CP, CP*: |Stab| 117600, 2352, 784; n_P and m_π value numbers; sets 39 414 816 / 1 970 740 800 / 5 912 222 400. | `EXISTS-PARTIAL` | BD [8], D [17], CP [10, Thm 3.9]; numbers and stabiliser orders partly computed here (`copycount.py`, `checks_F.py`) |

## 2. Sources read (as noted below, some were read only in abstract or from earlier gate records)

- **Gavrilyuk–Mogilnykh, Des. Codes Cryptogr. 73 (2014) 969–982, Lemma 4** — the four pattern identities;
  used as published (C3).
- **Gavrilyuk–Metsch, JCTA 127 (2014) 224–242, Theorem 1.1** — the modular equality (C4).
- **Cossidente–Pavese, J. Algebraic Combin. 49 (2019) 193–208 (arXiv:1707.01878), Theorem 3.9 and
  Remark 3.16** — the CP class at q = 7 and its n_P, m_π.
- **Gavrilyuk–Matkin, JCD 26 (2018) 563–580** — the q = 7 frontier (x ∈ {18,21,24,25} up to complements).
- **The author's own Zenodo notes [1]–[5]** — cited as the source of the x = 21, 24 stabiliser-theorem and
  of hand proofs for elations / orders 7, 19; the paper's §9 says they were not all read in full.
- **No Lean/Isabelle/Coq development** of Cameron–Liebler line classes (GitHub search 0; Mathlib has no
  file with the name at commit e533319, as the paper states).

## 3. Published mathematics

The classification of all Cameron–Liebler line classes of PG(3,5) [14]; the modular equality [15]; the
pattern identities [16]; the constructions BD [8], D [17], CP [10]; the survey [19]. The paper's
theorem is a *computer-assisted classification with a stabiliser assumption at q = 7, x = 25*, which
none of these states.

## 4. Gaps

- Paywalled 2025–2026 journal issues are covered through zbMATH indexing only.
- Private or unindexed manuscripts cannot be excluded.
- Some cited notes [3,4,5] were not read in full by this scout (the paper's own §9 says the same).
- A search cannot prove absence; the `NONE-FOUND` rows mean "not found in the sources listed".

## 5. What the paper may claim and may not

May claim: Theorem 1.1 (the x = 25 classification under a non-trivial stabiliser) as its own
computer-assisted result, with §9's coverage limits; the hand lemmas C6, C7, C8, C10, C14, C16, C18 and C20 as the paper's own
(with the elementary-lemma caveat for C18, C20); the computations C5, C9, C11, C12, C15, C17, C19,
C24, C25 as own computations reproduced in the supplement.

May **not** claim first-ness for: the modular equality [15], the pattern identities [16], the
constructions BD, D, CP, the q ≤ 5 classifications, the semisimple/unipotent class count, or the
pattern-table method. No unqualified "first" language: the paper's §8 is a search record, and the
paper's abstract/introduction state the theorem without priority wording.


## Addendum (2026-12-23)

C3 above is corrected in place (the fourth identity is `χ q²(q+1)`, no factor 1/2; the paper and
`pattern_identity.py` use that form) and C21 is corrected in place (`|PGL(4,7)| = 2¹⁰3⁴5²7⁶19`, twelve classes
of cyclic subgroups of prime order). In the final paper the literature section is §9 (prior art) and §8 is the
verification record.
