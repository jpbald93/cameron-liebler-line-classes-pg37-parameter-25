**Verdict: minor revision.** The classification and its arithmetic check out at every point tested, but the equation/item numbering is ambiguous, one hand-lemma count is wrong, several Lean items are near-tautologies presented as formalisations of lemmas, and the front matter breaks house format and contradicts §7.

1. **F1 (major) — §2, §4, §5, Table 2 caption.** Displayed equations are unnumbered, but the text cites "(1)", "(2)", "(3)", "(4)" as equations. The same symbols also denote items (1)–(4) of Lemma 2.2. Examples:
   - In Lemma 4.1, "by (3) $T_{PQ}\equiv\alpha_P+\beta_Q$" means the decomposition $p=\nu+\mu+c_0$.
   - In §4.4(iii) and §5.1, "(3)" means Lemma 2.2(3).
   - The sentence "Here (3) is a form of (1)" is unreadable under either reading.
   - Table 2 and §4–5 cite "the numbers (2)", with no tag.
   
   This matters because each proof step depends on which identity is invoked. Fix: tag the displays (2.1)–(2.4) and always write "Lemma 2.2(k)" for the items.

2. **F2 (minor) — Lemma 4.5, proof.** "the other $q^2$ fall into orbits of length $r$" is miscounted.
   - On $P\in A$ there are $q^2+q+1$ lines. Removing the $q+1$ lines of $A$ and the line $CP$ leaves $q^2-1$.
   - Likewise, removing $m$ and the $q+1$ lines on $C$ from the lines of $\sigma$ leaves $q^2-1$.
   
   The statement "between 0 and $q^2$" in (b) and (c) is therefore true but not sharp. For $q=7$, $r=3$ the largest admissible multiple of 3 is 48 either way, so no computation is affected. Fix: replace $q^2$ by $q^2-1$ in (b), (c) and the proof.

3. **F3 (major) — §8, Statement sheet, §7 ("the hand lemmas of Sections 2, 4 and 5 have a Lean counterpart").** Several declarations are restatements of their own hypothesis:
   - `homology_two_s` is `h.symm`.
   - `homology_r_point` is one `linarith` step.
   - `involution_parity` and `transversal_corollary` are linear rearrangements.
   
   None of these encodes the geometry. Lemma 5.1(a),(d), Lemma 5.3(a),(c),(d), the range bounds of Lemma 4.5, and the integrality of $N$ are not formalised at all. Listing these declarations against "Lemma 5.3 (b)", "Lemma 4.5 (c), (b)" and so on overstates the Lean coverage. Fix:
   - label these items "arithmetic step only";
   - add Lemma 5.1(a),(d) and Lemma 5.3(a),(c),(d) explicitly to the "not formalised" list;
   - drop "have a Lean counterpart" for Sections 4–5.

4. **F4 (minor) — Lean `converse_point_sums` versus Lemma 2.1 and the `IsCL` definition.**
   - The conclusion gives weights with indicator line sums but does not prove $\sum u = x$. So it does not establish `IsCL X x` in the package's own sense.
   - §2 nevertheless uses the converse together with "number of lines … equal to $57x$".
   
   Fix: either prove `S.IsCL X x'` for the appropriate $x'$, or state in §8 that the parameter is not derived.

5. **F5 (minor) — Lean `Setup` and Lemma 5.5.** `Setup.card_point` forces $q^2+q+1$ lines per point, so a projective plane is not an instance. `quadrangle_of_five` therefore applies to PG(2,7) only via the ambient PG(3,7)-like structure. That is valid, but §8 presents it as "a projective plane" statement. Fix: add one sentence explaining how the lemma is instantiated.

6. **F6 (minor) — `PG25/Lemmas.lean` module docstring.** The docstring lists `homology_r_line`, which does not exist at the pin. Fix: remove it, or add the declaration for Lemma 4.5(b).

7. **F7 (minor) — §7(3) versus Table 3.** The two passages disagree:
   - §7(3): "The enumerations for three of the four types of order 7 were made with two programs (fplll and the box-pruned enumerator)".
   - Table 3 caption: only "two types were done with fplll".
   
   Fix: reconcile the counts and name the types.

8. **F8 (major) — header, §1, §7, §8.** The text contradicts itself on independent checking and breaks house format:
   - §1 says "Nothing here has been checked by another person", and §7 says "No part of the paper has been read or rerun by another person".
   - §8 claims independent four-family review, a blind restatement, and reproduction "on two independent machines".
   - The header carries a version token ("Final version, 2026-12-23") and process-layer jargon, against the house rules.
   
   Fix:
   - remove the header line;
   - state precisely what the reviews and the reruns were, and who or what ran them;
   - make §1, §7 and §8 agree.

9. **F9 (minor) — Abstract.** "For the six types of elements of order 2 and 3 … each type is settled by an argument on its fixed lines." This is inaccurate: the fixed-point-free involutions are settled by the Smith-form value $d_H=2$ (§3), not by a fixed-line argument. Fix: say "five of the six types".

10. **F10 (minor) — §1 and §2 on D.** The two descriptions of the derivation disagree:
    - §1: D is obtained "from it [BD] by derivation".
    - §2: D is obtained "from $\mathsf{BD}^*$ by exchanging …".
    
    Fix: use one consistent description.

11. **F11 (informational) — Gate C3 and C21.** These records disagree with the paper; the paper is correct in both cases.
    - Gate C3 records Lemma 2.2(4) with "$\chi q^2(q+1)/2$". The paper's $\chi q^2(q+1)$ is correct; I checked it on a star.
    - Gate C21 records $2^9$. $|\mathrm{PGL}(4,7)|=2^{10}3^45^27^619$ is correct.
    
    Fix: correct the gate records.

12. **F12 (informational) — numbers verified, no issue.** I checked the following and found them consistent:
    - Table 1, sets column: 39 414 816, 1 970 740 800 and 5 912 222 400.
    - All copy counts in Table 2 via eq. (2): the order-7 type (3,1) row (294, 294, 882; total 2940), the order-5 row (16), the involution rows (14 112, 28 224, 84 672 and 100 548, 804 384, 2 413 152), and both totals.
    - $4\cdot1\,659\,042=6\,636\,168$.
    - Table 3, $s$ and $k$ for all types.
    - Table 4, the orbit splits.
    - Table 5, column totals and the removal breakdown (summing to 2869).
    - The pattern counts 72, 2040, 48 and 12.
    - Corollary 4.2, the sizes of $|S|$.
    - Step 1: $13\cdot285-3692=13$.
    - Table 6: cases total 10 685, proof-checked cases 288, distributions total 403.

13. **F13 (informational).** Checked: eq. (2) in Lean (`invariant_copy_count`) matches the paper; Lemma 4.1/`residue_lemma`, Lemma 4.3/`diag_constant` and `pencil_sum_identity` match their statements; §9 prior art is correctly scoped, and [GMo14] and [GMe14] are cited without priority claims; no issue.