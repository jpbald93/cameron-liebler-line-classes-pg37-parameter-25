# Layer 15 — claim by claim against the literature (from the gate)

The gate is `GATE.md` (25 rows; decision `REFRAME`; claims frozen 2026-12-23T00:16Z, prior-art search
00:16–00:25Z; log `SCOUT.md`). The two `EXISTS-FULL` rows (the pattern identities [GMo14, Lemma 4] and the
modular equality [GMe14, Theorem 1.1]) are carried into the paper as explicit citations (Lemma 2.2 and the
paragraph after it), not as claims. Every other row is `NONE-FOUND` or `EXISTS-PARTIAL` with a named gap.

| statement / claim of the paper | gate id and verdict | what the paper may say, and says |
|---|---|---|
| Theorem 1.1 (x = 25 with non-trivial stabiliser: BD, D, CP or a dual) | C1 `NONE-FOUND`: arXiv 33 entries (23 Dec 2026), zbMATH 51 records, OpenAlex 21 works since 1 Nov 2026, Zenodo 12 relevant records (all the author's), GitHub Lean 0; paper §9 search of 21–22 Dec 2026. Gap: paywalled issues by indexing only; private manuscripts | the paper states the theorem as its computer-assisted result; §9 records the searches and their limits; no priority sentence beyond the search record. |
| Lemma 2.1 (point sums; converse from integer weights) | C2 `EXISTS-PARTIAL`: line-count identity classical [GMo14]; converse the row-space characterisation [CL82, Pe91]; no earlier formalisation located | proved in prose and Lean (§8); no priority claimed; the paper presents it as the dictionary for the computation. |
| Lemma 2.2 (four pattern identities) | C3 `EXISTS-FULL`: [GMo14, Lemma 4], published | cited as [GMo14, Lemma 4] and tested, not claimed; no formalisation claimed. |
| Modular equality | C4 `EXISTS-FULL`: [GMe14, Theorem 1.1], published | cited as [GMe14, Theorem 1.1], tested, not claimed. |
| Theorem 3.1 (orders 5, 7, 19, Table 3) | C5 `NONE-FOUND`: no published list; parts by hand in the author's [Ba26e, Ba26g] as §3 says | reported as reproduced computations; §3 names the hand proofs of [Ba26e, Ba26g]. |
| Lemma 4.1 (two skew lines, r ≥ 3) | C6 `NONE-FOUND` | proved in prose; the residue core is Lean; no source claimed. |
| Corollary 4.2 (transversal count, mod q+1) | C7 `EXISTS-PARTIAL`: affine analogue in [Ba26f] (abstract read); projective version not located | proved in prose; cites [GMo14, Lemma 1] and [Ba26f]; no priority for the affine form. |
| Lemma 4.3 | C8 `NONE-FOUND` | proved in prose; the {0,1} lifting is Lean. |
| Theorem 4.4 | C9 `NONE-FOUND` | computation, reproduced by `checks_F.py`. |
| Lemma 4.5 | C10 `NONE-FOUND`: related identities in [Ba26e, Ba26g] not this lemma | proved in prose; arithmetic core in Lean. |
| Theorem 4.6 (Table 4) | C11 `NONE-FOUND` | computation. |
| Theorem 4.7 (Table 5) | C12 `NONE-FOUND`; inputs [GMe14], [GMo14] cited | computation; inputs cited, not claimed. |
| Corollary 4.8 | C13 `NONE-FOUND` (assembly of Theorems 4.4, 4.6, 4.7) | corollary; counts 252/252/504/504 = 1512 from eq. (2). |
| Lemma 5.1 | C14 `NONE-FOUND` | proved in prose; identities in Lean. |
| Theorem 5.2 | C15 `NONE-FOUND` | computation. |
| Lemma 5.3 | C16 `NONE-FOUND` | proved in prose; orbit-number core in Lean. |
| Proposition 5.4 | C17 `NONE-FOUND` | computation; exact certificates for F2. |
| Lemma 5.5 | C18 `EXISTS-PARTIAL`: elementary finite geometry (folklore), no specific source located | proved in prose and Lean; no priority claimed. |
| Theorem 5.6 (step 1, step 2, second route, second stage) | C19 `NONE-FOUND`; step-2 proof check in this task (all 13 profiles) | computation; §8 records the completed proof check, its workload partitioned over two machines. |
| Equation (2) (invariant copies) | C20 `EXISTS-PARTIAL`: elementary orbit–stabiliser counting (folklore) | stated and formalised in Lean (`invariant_copy_count`); no priority claimed. |
| §2 element types / Table 2 / stabiliser orders | C21 `EXISTS-PARTIAL`: semisimple/unipotent classification folklore; tables computed | computed files named; classes cited [BD99, GMP18, CP17]. |
| §7 "what is checked and what is not" | C22 `NONE-FOUND`: own verification record | audited in layer 14; updated for the completed proof check and the Lean core (§8). |
| §9 literature and priority | C23 `EXISTS-PARTIAL`: own search 23 Dec agrees with §9; [Ba26e, Ba26f, Ba26g] not read in full | §9 keeps its coverage limits ("a search of this kind can only report what it did not find"); no first-ness sentence. |
| Supplement / proof check of step 2 | C24 `NONE-FOUND`: own computation | reproduced: 3372 SHA256SUMS, `checks_F.py --hom2` 17 PASS, full `checks_F.py` 95 PASS, proof check 13/13 profiles (10685 cases), rerun 13/13 agreement (§8). |
| Table 1 (six classes, stabilisers, n_P/m_π, sets) | C25 `EXISTS-PARTIAL`: BD [BD99], D [GMP18], CP [CP17, Thm 3.9]; numbers computed | constructions cited; `checks_F.py` PASS for the representatives, stabilisers, dual=complement; sets column recomputed (layer 14). |
| Lean core (§8: 15 statements in abstract form) | gate rows C2, C6, C7, C8, C10, C14, C16, C18, C20 `NONE-FOUND`; `EXISTS-PARTIAL` for the folklore mathematics; no earlier formalisation located | §8 says what is formalised, in which abstract form, and lists what is not; no theorem of Theorem 1.1 claimed formalised; layer 10 bridges and layer 13 blind restatement recorded. |
| §9 "what is not ours" | carries C2–C5, C7, C18, C20, C21, C25 | the paper names [GMo14, Lemma 4] and [GMe14, Theorem 1.1] as published inputs, the constructions BD, D, CP, the q ≤ 5 classifications [GMa18], the hand proofs of [Ba26e, Ba26g], the affine analogue [Ba26f], and records that the search found no earlier list or stabiliser bound. |

What the paper may claim (gate §5): the classification of Theorem 1.1 as its own computer-assisted result with
§9's coverage limits; the hand lemmas C6–C18, C20 as the paper's own (C18, C20 elementary folklore, no priority);
the computations as reproduced; and the Lean core as an abstract formalisation of the listed statements. It may
not claim first-ness for the modular equality, the pattern identities, the constructions, the q ≤ 5
classifications, the semisimple/unipotent class count, or the pattern-table method; §9 says none of them is ours.

Searches actually run (recorded in `SCOUT.md`): arXiv API all-fields `Cameron-Liebler` (33 entries), zbMATH Open
(51 records), OpenAlex (21 works since 1 Nov 2026 and 7 for the q = 7 query), Zenodo (12 relevant records),
GitHub code search (0 Lean), and the author's search of 21–22 December in §9. Coverage limits (repeated from the
gate): paywalled 2025–2026 issues through zbMATH indexing only; private or unindexed manuscripts cannot be
excluded; [Ba26e, Ba26f, Ba26g] not re-read in full; time cutoff 2026-12-23T00:25Z.
