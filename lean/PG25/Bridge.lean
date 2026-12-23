import PG25.Basic
import PG25.Lemmas
import PG25.Geometry
import PG25.Copies

/-!
# Layer-10 definition bridges

Restatements of the local definitions and main declarations under the prose names of the paper.
-/

set_option linter.unusedSectionVars false

namespace PG25

open Finset
open scoped Classical

variable {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P] [DecidableEq L]

lemma bridge_isCL_iff (S : Setup (P := P) (L := L)) (X : Finset L) (x : ℚ) :
    S.IsCL X x ↔ ∃ u : P → ℚ,
      (∀ l, ∑ P ∈ S.lnPts l, u P = if l ∈ X then 1 else 0) ∧ ∑ P, u P = x := Iff.rfl

lemma bridge_nCount (S : Setup (P := P) (L := L)) (X : Finset L) (P : P) :
    S.nCount X P = ((X.filter (fun l => S.Inc P l)).card : ℚ) := rfl

lemma bridge_lsumQ (S : Setup (P := P) (L := L)) (u : P → ℚ) (l : L) :
    S.lsumQ u l = ∑ P ∈ S.lnPts l, u P := rfl

alias bridge_pencil_sum_identity := PG25.Setup.pencil_sum_identity
alias bridge_converse_point_sums := PG25.Setup.converse_point_sums
alias bridge_residue_lemma := PG25.residue_lemma
alias bridge_diag_constant := PG25.diag_constant
alias bridge_transversal_corollary := PG25.transversal_corollary
alias bridge_homology_r_point := PG25.homology_r_point
alias bridge_homology_r_flag := PG25.homology_r_flag
alias bridge_homology_two_s := PG25.homology_two_s
alias bridge_involution_two_lines := PG25.involution_two_lines
alias bridge_involution_parity := PG25.involution_parity
alias bridge_quadrangle_of_five := PG25.quadrangle_of_five
alias bridge_quadrangle_of_four := PG25.quadrangle_of_four
alias bridge_conj_fiber_card := PG25.conj_fiber_card
alias bridge_orbit_fiber_card := PG25.orbit_fiber_card
alias bridge_invariant_copy_count := PG25.invariant_copy_count

end PG25
