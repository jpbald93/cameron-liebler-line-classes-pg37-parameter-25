# LAYER 13 — blind re-formalisation (writer: gemini-4-argon)

The writer read only `layer13/blind_extract.txt` (a nine-item prose extract of the formalised core,
written without any Lean identifier, paper citation or code), and produced a single Lean file
restating the items as `blind_1` … `blind_9` with `:= by sorry`
(`layer13/BLIND_RESTATEMENT_ARGON.raw.md`, 5317 chars, 30 s; timings in `layer13/argon_times.txt`).
The code block was extracted to `records/PaperPG25Blind.lean` (106 lines; one `def` had to be marked
`noncomputable` because Mathlib's classical decidability is noncomputable) and type-checked at the pin:
9 `declaration uses 'sorry'` warnings, 0 errors. The writer had not written the Lean, the paper or any
review of them before this run.

## Pairing (by inspection)

| blind | Lean declaration(s) | comparison |
|---|---|---|
| blind_1 | `pencil_sum_identity` (`PG25/Basic.lean:166`), `converse_point_sums` (`PG25/Basic.lean:187`) | identical content: the point-sum formula (the two cases in the opposite order) and the converse producing a rational weight function with indicator line sums; the blind class is the same row-space definition over an incidence structure with the same four incidence axioms |
| blind_2 | `residue_lemma` (`PG25/Lemmas.lean:79`) | identical, including `r ≥ 3`, `ZMod r`, nonempty `A`, `B` and the conclusion “α or β is constant” |
| blind_3 | `transversal_corollary` (`PG25/Lemmas.lean:156`) | identical two conjuncts |
| blind_4 | `diag_constant` (`PG25/Lemmas.lean:136`) | identical hypotheses and conclusion; the blind statement writes congruence as `Int.ModEq`, the Lean one as equality of casts in `ZMod r` — equivalent |
| blind_5 | `homology_r_flag`, `homology_r_point` (`PG25/Lemmas.lean:173`, `PG25/Lemmas.lean:166`) | identical two clauses (order swapped); the blind state quantifies `q, r` in the second clause too, harmless |
| blind_6 | `involution_two_lines`, `involution_parity` (`PG25/Lemmas.lean:189`, `PG25/Lemmas.lean:202`) | identical alternating-sum clause; the parity clause is `t − T = 2s ∧ Even (t − T)` versus `t − T = 2s ∧ (t − T) % 2 = 0` — equivalent |
| blind_7 | `homology_two_s` (`PG25/Lemmas.lean:185`) | identical (the same equation, reversed) |
| blind_8 | `quadrangle_of_five`, `quadrangle_of_four` (`PG25/Geometry.lean:28`, `PG25/Geometry.lean:164`) | identical two clauses; “no line contains k points” is written `< k` (i.e. `≤ k−1`) and the incidence structure has the same axioms (two lines meet in at most one point written as a filter of cardinality `≤ 1`) |
| blind_9 | `conj_fiber_card`, `orbit_fiber_card`, `invariant_copy_count` (`PG25/Copies.lean:36`, `PG25/Copies.lean:113`, `PG25/Copies.lean:181`) | identical cleared-denominator identity `t |C| = |H| m`; `H`, `C` are written as finset filters over the finite group, and the conjugacy count uses `x g x⁻¹ = h` where the Lean uses `x⁻¹ g x = h` — the same conjugacy class (the map `x ↦ x⁻¹` is a bijection) |

## Recorded differences

No difference of mathematical content was found. Encoding differences only: (i) the blind writer
writes incidence as a `Prop` structure with `open Classical` where the Lean uses a Boolean `inc`;
(ii) `Int.ModEq` versus `ZMod` cast equality in item 4; (iii) `Even` versus `% 2 = 0` in item 6;
(iv) `x g x⁻¹` versus `x⁻¹ g x` in item 9 (same conjugacy class); (v) the blind writer quantifies two
extra integer variables in the second clause of item 5. The pairing was made by inspection from the
paper's list of formalised statements; it is not a machine-checked equivalence proof (as for the
companion papers).

The layer-13 record is not the end of the ladder: `LAYER14.md` (restatement audit) and
`LAYER15_CLAIMS.md` (claim by claim against the signed gate) follow, before the hand-back.
