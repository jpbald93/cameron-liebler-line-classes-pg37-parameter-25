# STATEMENT SHEET — PaperPG37X25 (paper ↔ Lean correspondence, pin `4dc41c5`)

Pinned tree: `lean/` (commit `4dc41c58552ef446410587e5c60938cbe5999293`, at which the battery ran; project `PG25`,
files `PG25/Basic.lean` 239 lines, `PG25/Lemmas.lean` 208, `PG25/Geometry.lean` 173, `PG25/Copies.lean` 197,
`PG25/Bridge.lean` 47, `PG25/SatWitness.lean` 207 (layer-8b witnesses), root `PG25.lean` (6 lines), `Check.lean` (54 lines)). Every Lean declaration named below exists at the pinned
commit; line anchors are in `PAPER.md` §8. The `Setup` statements use an abstract finite incidence structure (`Setup`, `PG25/Basic.lean:28`): types `P` of
points and `L` of lines, a Boolean incidence `inc`, `q ≥ 2`, every line has `q+1` points, every point lies on
`q²+q+1` lines, two distinct points lie on a unique line, and two distinct lines share at most one point. The
arithmetic declarations (`Lemmas.lean`) have no `Setup`; `residue_lemma` asks only for nonempty `A`, `B` (no
finiteness); the copy-count declarations use a finite group acting on a finite set. No projective space over $\mathbb{F}_7$, field or
collineation group is constructed; the 15 `bridge_*` aliases and the three definition lemmas are definitional
restatements, not equivalence proofs with the geometric definitions. The layer-8b witnesses in `PG25/SatWitness.lean`
instantiate the abstract `Setup` on the point–line geometry of $\mathrm{PG}(3,2)$ ($q=2$, 15 points, 35 lines) and the
arithmetic statements at small integer values, to certify that the hypotheses of all 24 audited declarations are
jointly satisfiable.

## Formalised (Lean)

| paper item | Lean declaration | statement |
|---|---|---|
| Lemma 2.1 (first sentence) | `pencil_sum_identity` (`PG25/Basic.lean:166`) | for a class `X` in row-space form (`IsCL`, `PG25/Basic.lean:58`) with parameter `x` and every line `m`: `∑_{P∈m} n_P = (q+1)x + q(q+1)[m∈X]`, where `nCount X P = #(X ∩ lines P)` |
| Lemma 2.1 (second sentence) | `converse_point_sums` (`PG25/Basic.lean:187`) | if `w : P → ℤ` has every line sum `(q+1)x` or `(q+1)x + q(q+1)`, then the lines of the larger sum form a class: there are `X` and `u : P → ℚ` with line sums the indicator of `X` |
| Lemma 4.1 (combinatorial core) | `residue_lemma` (`PG25/Lemmas.lean:79`) | for nonempty `A, B`, `r ≥ 3`, `α : A → ZMod r`, `β : B → ZMod r` with `α a + β b ∈ {0,1}` for all `a, b`: `α` or `β` is constant |
| Corollary 4.2 (arithmetic step only) | `transversal_corollary` (`PG25/Lemmas.lean:156`) | `x = (q+1)s − q(e₁+e₂)` implies `(q+1) ∣ x − (e₁+e₂)` and `x = (q+1)(s−e₁−e₂) + (e₁+e₂)` |
| Lemma 4.3 (core) | `diag_constant` (`PG25/Lemmas.lean:136`, arithmetic core) | `a, b : A → ℤ` {0,1}-valued with `a P − b P ≡ a Q − b Q (mod r)`, `r ≥ 3`, have `a P − b P = a Q − b Q` |
| Lemma 4.5 (c) (arithmetic step only; the same shape is (b)) | `homology_r_point` (`PG25/Lemmas.lean:166`) | `x − V + (q+1)s = s + u + r k` ⇒ `x − V + q s − u = r k` |
| Lemma 4.5 (a) (arithmetic step only) | `homology_r_flag` (`PG25/Lemmas.lean:173`, with `q + 1 ≠ 0`) | with `x = U + V − (q+1)N` and the pencil identity `2x − U − V + (q+1)(s+t) = x + (q+1)(u+v+rk)`: `s + t − u − v − N = r k` |
| Lemma 5.3 (b) (arithmetic step only; `h.symm`, a rearrangement) | `homology_two_s` (`PG25/Lemmas.lean:185`) | `a + b − u − v − N = 2 s` ⇒ `2 s = a + b − u − v − N` |
| Lemma 5.1 (c) (arithmetic step only) | `involution_two_lines` (`PG25/Lemmas.lean:189`, with `q + 1 ≠ 0`) | the alternating sum of the four pencil identities: `t′ = R_a + C_b − t − e₁ − e₂` |
| Lemma 5.1 (b) (arithmetic step only) | `involution_parity` (`PG25/Lemmas.lean:202`) | `t = T + 2 s` ⇒ `t − T = 2s` and `(t−T) % 2 = 0` |
| Lemma 5.5 (first clause) | `quadrangle_of_five` (`PG25/Geometry.lean:28`) | `A : Finset P`, `5 ≤ #A`, every line meets `A` in at most 3 points: there is `B ⊆ A`, `#B = 4`, every line meets `B` in at most 2 points (`IsQuad`, `PG25/Geometry.lean:25`) |
| Lemma 5.5 (second clause) | `quadrangle_of_four` (`PG25/Geometry.lean:164`) | `A : Finset P`, `4 ≤ #A`, every line meets `A` in at most 2 points: `∃ B ⊆ A`, `IsQuad S B` |
| Equation (2) (step 1) | `conj_fiber_card` (`PG25/Copies.lean:36`) | for a finite group `G` acting on a finite set `X`, `H ≤ G`, `g : G`: `|{x : G : x⁻¹ g x ∈ H}| = |{h ∈ H : h conjugate to g}| · |C_G(g)|` |
| Equation (2) (step 2) | `orbit_fiber_card` (`PG25/Copies.lean:113`) | `|{x : G : x⁻¹ g x ∈ Stab(Y)}| = |{Z ∈ orbit(Y) : g·Z = Z}| · |Stab(Y)|` |
| Equation (2) | `invariant_copy_count` (`PG25/Copies.lean:181`) | cleared-denominator form: `t |C_G(g)| = |Stab(Y)| · |{Z ∈ orbit(Y) : g·Z = Z}|` |
| layer 10 bridges | `bridge_isCL_iff` (`PG25/Bridge.lean:21`), `bridge_nCount` (`:25`), `bridge_lsumQ` (`:28`), and 15 `bridge_*` aliases of the statements above | restatements of the local definitions and the 15 statements under their prose names |

## Not formalised

Anything at PG(3,7) itself (no points, lines, planes, field in Lean); the equivalence of the row-space definition of a
class with the spread definition ([CL82; Pe91]); the geometric reductions behind Lemmas 4.1, 4.3, 4.5, 5.1 and 5.3
(the lemmas are formalised as their arithmetic/shape cores); Lemma 5.1(a), (d) and the second clause of Lemma 5.1(c)
(`t′_ab ≡ T_ab mod 2`); Lemma 5.3(a), (c), (d) and the range `s_{P,m} ∈ {0,…,3}`; the range bounds and the
integrality of `N` in Lemma 4.5; the parameter in the converse of Lemma 2.1 and its integrality; the projective-plane
instantiation of Lemma 5.5 (the Lean statement is for `Setup`, a PG(3,q)-type structure without planes, and its proof
uses only the unique-line and at-most-one-point axioms); the incidence count in Corollary 4.2; Lemma 2.2 (Lemma 4 of
[GMo14]) and the modular equality (Theorem 1.1 of [GMe14]), used as published; the computational Theorems 3.1, 4.4,
4.6, 4.7, 5.2, 5.6, Proposition 5.4 and Proposition 3.2; all numbers of Tables 1–6; the full statement of Theorem 1.1.

## Status labels used in the paper

Lean (abstract form); checked computation; cited; prose.
