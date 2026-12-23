**Verdict: minor revision** — I found no error in the mathematics or the tabulated numbers, and the round-1 corrections I can identify from the gate addendum are made correctly, but one mislabelled sentence in §2, several labelling gaps and inconsistencies in the verification records remain. REVIEW_TRIAGE.md was not among the materials given to me, so round-1 corrections are checked only as far as they are visible in the addenda.

**F1 (minor) — §2, "The known classes".** "$\mathsf{D}$ … is obtained from $\mathsf{BD}$ by exchanging the 49 lines on a point outside a plane on it with the 49 lines of the plane off the point" contradicts Table 1. $\mathsf{BD}$ has no point with $n_P\ge 49$, so the only admissible swap is at a point with $n_P=4$ in a plane with $m_\pi=53$. That swap produces a point with $n_P=53$ and 49 points with $n=5$, which is the row of $\mathsf{D}^*$. $\mathsf{D}$ (with $4^1$, $52^{49}$) arises from $\mathsf{BD}^*$. Fix: write "$\mathsf{D}^*$ is obtained from $\mathsf{BD}$ (equivalently $\mathsf{D}$ from $\mathsf{BD}^*$)", or relabel.

**F2 (minor) — §2, §4.4, §5.1 (numbering).** Equations (1)–(4) and items (1)–(4) of Lemma 2.2 share numbers and are used unqualified side by side. Examples: "Here (3) is a form of (1)"; §4.4 "Conditions (1), (2) and (4) must have a solution" next to "A solution of (4) is discarded"; §5.1 check (iii) "identities (2) and (4) for $L_2$" next to "the numbers … of (2)". Fix: letter the lemma items (i)–(iv), or always write "Lemma 2.2(4)".

**F3 (minor) — labels of Theorems 4.7, 5.6, Proposition 5.4, Corollary 4.8.**
- Theorem 4.7 is labelled "(Lemma 2.2, the modular equality and computation)" but the 48 patterns rest on Lemma 4.3 and the final test on Lemma 2.1. The gate addendum itself records the dependence on C8.
- Proposition 5.4 "(computation)" and Theorem 5.6 use the modular equality [GMe14] (the 48 pairs, the local types); neither label says so. Theorem 5.6 also rests on Proposition 5.4.
- Corollary 4.8 carries no mark, so by the §7 rule it reads as "proved in prose", yet it is an assembly of three computations.

Fix: complete the labels and mark Corollary 4.8 "(computer-assisted)".

**F4 (minor) — §6.** "no class with $x\in\{18,21,24\}$ is fixed by an element of order 5, 7 or 19 (lattice enumerations)" has no numbered statement, table row or named record. Theorem 3.1 and Table 3 are for $x=25$ only. Fix: add the runs to Table 3 or cite the result files. For order 5, $d_H=5$ already suffices; say so.

**F5 (minor) — §6.** "a seventh class … would have no collineation at all, and it could not be found by any search that prescribes a group" is too broad. Theorem 1.1 concerns $\mathrm{PGL}(4,7)$ only; a class fixed by a correlation is not excluded. Fix: "a group of collineations", as in §1.

**F6 (minor) — §8 and Statement Sheet, Lemma 5.3(b).** `homology_two_s` is `h.symm`: its hypothesis is its conclusion with the sides swapped. It formalises nothing, yet it counts among the "15 mathematical statements" and in the mutation and ablation figures. `involution_parity` and `homology_r_point` are one-line rearrangements of an assumed identity. Fix: derive $2s=a+b-u-v-N$ from the three pencil identities (as `homology_r_flag` does for $r$), or drop the item and list Lemma 5.3 as prose.

**F7 (minor) — §8 battery figures.**
- "24 theorem/lemma declarations audited besides the bridge module": the four non-bridge modules shown contain 21 (6 + 10 + 2 + 3). 24 is reached only by adding the three bridge lemmas.
- "linter 0 warnings" is reported while the sources set `linter.unusedVariables`, `unusedSectionVars`, `unnecessarySeqFocus` and `unreachableTactic` to false. State that, or re-run with them enabled.
- "0 unused" hypotheses: `[Nonempty A] [Nonempty B]` in `residue_lemma` are not used by the proof, and `Setup.inter_le_one` follows from `uniq_line`. Say that instance arguments and structure fields were outside the ablation.
- The 120 constants, the 6 tamper cases and the 55 mutations cannot be checked from the text; `Check.lean` was not supplied.

**F8 (minor) — Statement Sheet versus Lean and paper.**
- `residue_lemma` is described as "for finite nonempty `A, B`" in the table and "no finiteness" in the header. The Lean has no `Fintype`.
- The hypothesis `q + 1 ≠ 0` of `homology_r_flag` and `involution_two_lines` is omitted from the sheet.
- The sheet's "Not formalised" list is shorter than the paper's. It lacks the range bounds, the integrality of $N$, the parameter in the converse of Lemma 2.1, the plane instantiation of Lemma 5.5 and the row-space/spread equivalence.
- Neither list mentions the second clause of Lemma 5.1(c) ($t'_{ab}\equiv T_{ab}$ mod 2) or the range $s_{P,m}\in\{0,\dots,3\}$ of Lemma 5.3(b).

All other declarations match their descriptions. The eleven line anchors I recounted (`Setup` :28; `IsCL` :58; `pencil_sum_identity` :166; `converse_point_sums` :187; `residue_lemma` :79; `IsQuad` :25; `quadrangle_of_five` :28; `conj_fiber_card` :36; the three bridge lemmas :21, :25, :28) are correct.

**F9 (minor) — Gate record after the round-1 reconciliation.**
- C10 still gives ranges "[0, q²]" for (b) and (c); the paper and its proof give $q^2-1$.
- C19 and C24 still say "on two independent machines", and the addendum says "the proof check on two independent machines". The paper now correctly says the workload was split ("not two complete reproductions"). Align the gate.
- "kept as frozen" and "also fixed in place above" contradict each other. Keep the original rows visible.
- C19 lists a dependence on C13 (Corollary 4.8), which Theorem 5.6 does not use; C3, C4 and C20 are missing.
- The gate and SCOUT cite by the draft's numeric keys ([16], [15], [3,4,5]); the paper uses [GMo14] and so on. Add a key map.

**F10 (minor) — SCOUT.** The search window is 00:16:30–00:25:00, yet §2 is headed "Competitor sources read in detail". Row 7 says these were taken from earlier gates; say that in §2. The header says Zenodo "newest 25", row 4 says "size=50".

**F11 (minor) — Abstract.** "For the six types of elements of order 2 and 3 the enumerations are out of reach; five are settled … and the remaining one … The last case, the homologies of order 2" has three problems. The fixed-point-free involution needs no enumeration (§3), so "out of reach" does not apply to it. "the remaining one" and "the last case" then name different types. The homologies of order 2 are already among the "five". Fix: reword.

**F12 (minor) — editing artefacts, some apparently from the revision.**
- §7: "No part of the paper has been read or rerun by another human referee; outside the automated verification of §8 …, the only Lean statements are …" is two sentences spliced into one that does not parse.
- Table 6 caption: "the run was repeated with every answer … verified by the proof checker in the initial run" is self-contradictory.
- "*Proof (How it is obtained).*" and "*Proof (Proof of Theorem 1.1).*".
- §3: a stray " ." after "forms of degree 6".
- §8 says "profiles" where §5.2 and Table 6 say "pairs".

**F13 (minor) — §5 opening.** "no lattice and no floating point is used: everything is integer arithmetic" conflicts with §5.2, where the Farkas vectors are "found in floating point". Fix: "no result depends on floating point".

**F14 (minor) — traceability.**
- §4.4 check (i) refers to "the run for the elements of order 6", which is described nowhere.
- Table 3 gives "(fplll)" instead of node counts for types (4) and (2,2), although the proof says all six were re-run with the certified build.
- [pysat] is cited only inside the [cadical] entry.
- Segre's theorem is used in §5.2 without a reference.
- The keys Ba26a, b, e, g, f and [partD] are inconsistent in style and order.

**F15 (minor) — hand proofs.**
- Lemma 5.5: the proof omits the case where no three points of the set are collinear. It is trivial; add one sentence.
- Lemma 4.3: say that both $\omega$ and $\omega'$ have order $r$. The proof needs this in $\langle L,E'\rangle$.
- Lemma 2.1: state after the lemma that the converse does not fix the parameter. The following paragraph does so only implicitly, through the "$57x$ lines" condition.

**F16 (minor) — §7 "What is not checked".** `rupcheck.c` is a purpose-written checker; its correctness, like nauty's canonical forms, is trusted. Add it to the list alongside "Python's rational arithmetic".

**F17 (informational) — §8, layer 10.** The "definition bridges" are `rfl`/`Iff.rfl` restatements and aliases. The Statement Sheet says so; §8 should repeat it. Five of the eight notions (`Setup`, `Inc`, `lnPts`, `ptLines`, `IsQuad`) have no bridge.

**F18 (informational) — header and §8.** The header line carries pipeline status ("Final version … layers 14–15 applied") and §8 names reviewer models with version numbers. Check these against the house rule on version tokens. §8 should also state that the present text postdates the text those reviewers saw.

**Checked, no issue.**
- **(A) Group orders and counts.** $|\mathrm{PGL}(4,7)|=2^{10}3^45^27^619=4\,635\,182\,361\,600$; the stabiliser orders; Table 1's sets column; the point counts ($=400$) and $\sum n_P$ ($=11400$) in every row; the complement relation $n\mapsto 57-n$; the residues 4, 5 mod 8.
- **(A) Table 2.** The twelve types with their fixed points and lines; every copy number against equation (2), with $|C_G(g)|=14406$, $400$, $1\,354\,752$, $33\,784\,128$ and $t=2400$, $48$, $48$, $4704$, $1225$, $49$, $49$, $350$, $56$, $56$, $175$, $28$, $28$; the totals $2940$, $32$, $1512$, $254\,016$, $6\,636\,168=4\cdot1\,659\,042$.
- **(A) Tables 3–6.** Table 3's $s$, $k$ and ranks; the ranks $143=65+78$ and $171=114+57$; the pattern counts $72/38$, $48/44$, $12/10$ and $2040$; the trivial-class controls $32$, $112$, $20$, $58$, $116$, $2794$; Table 5's totals and the removal count $2869$; all thirteen rows of Table 6 against the four histogram identities; the sums $10\,685$, $288$, $403$ and about 25 minutes; the 48 pairs and $F_1$–$F_3$.
- **(A) Hand proofs.** Lemmas 2.1, 4.1, 4.3, 4.5, 5.1, 5.3, Corollary 4.2, relations (4), the $\varphi$-duality in §4.3, the box-pruning inequalities and identity (4) of Lemma 2.2 (tested on a star) are correct as stated. $r\ge3$ is used where needed.
- **(Round 1)** The corrections listed in the gate addendum are in the text and correct: $2^{10}$, identity (4) without the factor $\tfrac12$, "up to conjugacy and powers", the characteristic-polynomial criterion, and the split-machine wording. The residual defects are F9, plus the wording artefacts in F11 and F12 if those sentences were edited in the revision.
- **(E)** [GMo14, Lemma 4] and [GMe14, Theorem 1.1] are cited, not claimed. There is no priority wording beyond the search record.
- **(F)** British spelling throughout; no citations in the abstract; no host names in the paper.
- **(G)** The descriptions of the enumerations, the certificates, the proof check and the second route are mutually consistent, apart from F12–F14.
- **(H)** The limits of the Lean core are stated plainly, apart from F6–F8 and F17.