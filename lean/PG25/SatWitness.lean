import PG25.Bridge

/-!
# Layer-8b non-vacuity witnesses

Hand-written witnesses for the statements left unresolved by the automated satisfiability
search of layer 8.  The incidence structure is the point–line geometry of `PG(3,2)`
(`q = 2`, fifteen points and thirty-five lines), which satisfies the abstract `Setup`
axioms; the arithmetic statements are instantiated at small integer values.  Each `*_sat`
theorem is a closed full application of the corresponding statement of the paper.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace PG25

open Finset

/-- the fifteen points of `PG(3,2)` (nonzero vectors of `F_2^4`) -/
abbrev P32 := Fin 15

/-- the thirty-five lines of `PG(3,2)`: the three-point sets of nonzero vectors with sum zero -/
def pg32LineList : List (Finset P32) := [
  {0, 1, 2},
  {0, 3, 4},
  {0, 5, 6},
  {0, 7, 8},
  {0, 9, 10},
  {0, 11, 12},
  {0, 13, 14},
  {1, 3, 5},
  {1, 4, 6},
  {1, 7, 9},
  {1, 8, 10},
  {1, 11, 13},
  {1, 12, 14},
  {2, 3, 6},
  {2, 4, 5},
  {2, 7, 10},
  {2, 8, 9},
  {2, 11, 14},
  {2, 12, 13},
  {3, 7, 11},
  {3, 8, 12},
  {3, 9, 13},
  {3, 10, 14},
  {4, 7, 12},
  {4, 8, 11},
  {4, 9, 14},
  {4, 10, 13},
  {5, 7, 13},
  {5, 8, 14},
  {5, 9, 11},
  {5, 10, 12},
  {6, 7, 14},
  {6, 8, 13},
  {6, 9, 12},
  {6, 10, 11}
]

def pg32Line (i : Fin 35) : Finset P32 :=
  pg32LineList.get ⟨i.val, by
    have h : pg32LineList.length = 35 := by decide
    rw [h]
    exact i.isLt⟩


/-- incidence of `PG(3,2)` -/
def pg32Inc (p : P32) (l : Fin 35) : Bool := decide (p ∈ pg32Line l)

/-- `PG(3,2)` as a `Setup` with `q = 2` -/
def pg32Setup : Setup (P := P32) (L := Fin 35) where
  q := 2
  hq := by norm_num
  inc := pg32Inc
  card_line := by decide
  card_point := by decide
  uniq_line := by
    intro P Q hPQ
    have hcard : ∀ P Q : P32, P ≠ Q →
        (univ.filter (fun l : Fin 35 => pg32Inc P l = true ∧ pg32Inc Q l = true)).card = 1 := by
      decide
    obtain ⟨l, hl⟩ := Finset.card_eq_one.mp (hcard P Q hPQ)
    refine ⟨l, ?_, ?_⟩
    · have hmem : l ∈ univ.filter (fun l : Fin 35 => pg32Inc P l = true ∧ pg32Inc Q l = true) := by
        rw [hl]; simp
      exact (Finset.mem_filter.mp hmem).2
    · intro m hm
      have hmem : m ∈ univ.filter (fun l : Fin 35 => pg32Inc P l = true ∧ pg32Inc Q l = true) := by
        simp [hm.1, hm.2]
      rw [hl] at hmem
      simpa using hmem
  inter_le_one := by
    intro l m hlm P Q h1 h2 h3 h4
    by_contra hPQ
    have hcard : ∀ P Q : P32, P ≠ Q →
        (univ.filter (fun l : Fin 35 => pg32Inc P l = true ∧ pg32Inc Q l = true)).card = 1 := by
      decide
    obtain ⟨l0, hl⟩ := Finset.card_eq_one.mp (hcard P Q hPQ)
    have huniq : ∀ m : Fin 35, pg32Inc P m = true ∧ pg32Inc Q m = true → m = l0 := by
      intro m hm
      have hmem : m ∈ univ.filter (fun l : Fin 35 => pg32Inc P l = true ∧ pg32Inc Q l = true) := by
        simp [hm.1, hm.2]
      rw [hl] at hmem
      simpa using hmem
    exact hlm ((huniq l ⟨h1, h3⟩).trans (huniq m ⟨h2, h4⟩).symm)

theorem mem_lnPts_sat : (0 : P32) ∈ pg32Setup.lnPts 0 ↔ pg32Setup.Inc 0 0 :=
  pg32Setup.mem_lnPts

theorem card_lines_through_eq_one_sat :
    (univ.filter (fun l : Fin 35 => pg32Setup.Inc 0 l ∧ pg32Setup.Inc 1 l)).card = 1 :=
  pg32Setup.card_lines_through_eq_one (by decide)

theorem sum_line_point_swap_sat :
    ∑ l ∈ pg32Setup.ptLines 0, ∑ P ∈ pg32Setup.lnPts l, (0 : ℚ)
      = ∑ P, ∑ l ∈ univ.filter (fun l : Fin 35 => pg32Setup.Inc 0 l ∧ pg32Setup.Inc P l),
          (0 : ℚ) :=
  pg32Setup.sum_line_point_swap 0 (fun _ => 0)

theorem nCount_eq_of_CL_sat :
    pg32Setup.nCount ∅ 0 = (pg32Setup.q : ℚ) * (pg32Setup.q + 1) * (0 : ℚ) + 0 :=
  pg32Setup.nCount_eq_of_CL ∅ 0 (fun _ => 0)
    (by intro l; simp [Setup.lsumQ]) (by simp) 0

theorem pencil_sum_identity_sat :
    ∑ P ∈ pg32Setup.lnPts 0, pg32Setup.nCount ∅ P
      = ((pg32Setup.q : ℚ) + 1) * 0
        + (pg32Setup.q : ℚ) * ((pg32Setup.q : ℚ) + 1) * (if (0 : Fin 35) ∈ (∅ : Finset (Fin 35)) then 1 else 0) :=
  pg32Setup.pencil_sum_identity ∅ 0
    ⟨fun _ => 0, by intro l; simp [Setup.lsumQ], by simp⟩ 0

theorem converse_point_sums_sat :
    ∃ (X : Finset (Fin 35)) (u : P32 → ℚ),
      (∀ l, l ∈ X ↔ (∑ P ∈ pg32Setup.lnPts l, (0 : ℤ)) = (pg32Setup.q + 1 : ℤ) * 0 + (pg32Setup.q : ℤ) * (pg32Setup.q + 1)) ∧
      (∀ l, pg32Setup.lsumQ u l = if l ∈ X then 1 else 0) :=
  pg32Setup.converse_point_sums (fun _ => 0) 0 (by intro l; left; simp)

theorem bridge_isCL_iff_sat :
    pg32Setup.IsCL ∅ 0 ↔ ∃ u : P32 → ℚ,
      (∀ l, ∑ P ∈ pg32Setup.lnPts l, u P = if l ∈ (∅ : Finset (Fin 35)) then 1 else 0) ∧
        ∑ P, u P = 0 :=
  bridge_isCL_iff pg32Setup ∅ 0

theorem bridge_nCount_sat :
    pg32Setup.nCount ∅ 0 = (((∅ : Finset (Fin 35)).filter (fun l => pg32Setup.Inc 0 l)).card : ℚ) :=
  bridge_nCount pg32Setup ∅ 0

theorem bridge_lsumQ_sat :
    pg32Setup.lsumQ (fun _ => (0 : ℚ)) 0 = ∑ P ∈ pg32Setup.lnPts 0, (0 : ℚ) :=
  bridge_lsumQ pg32Setup (fun _ => 0) 0

theorem quadrangle_of_five_sat :
    ∃ B : Finset P32, B ⊆ (univ : Finset P32) ∧ IsQuad pg32Setup B :=
  quadrangle_of_five pg32Setup univ (by decide) (by decide)

theorem quadrangle_of_four_sat :
    ∃ B : Finset P32, B ⊆ ({0, 1, 3, 7} : Finset P32) ∧ IsQuad pg32Setup B :=
  quadrangle_of_four pg32Setup ({0, 1, 3, 7} : Finset P32) (by decide) (by decide)

theorem int_dvd_small_sat : (0 : ℤ) = 0 :=
  int_dvd_small (r := 3) (by decide) (d := 0) ⟨0, by norm_num⟩ (by norm_num) (by norm_num)

theorem zmod_three_sat :
    (1 : ZMod 3) ≠ 0 ∧ (2 : ZMod 3) ≠ 0 ∧ (2 : ZMod 3) ≠ 1 ∧
      (-1 : ZMod 3) ≠ 0 ∧ (-1 : ZMod 3) ≠ 1 :=
  zmod_three 3 (by decide)

theorem residue_lemma_sat :
    (∀ a a', (fun _ : Fin 1 => (0 : ZMod 3)) a = (fun _ : Fin 1 => (0 : ZMod 3)) a')
      ∨ (∀ b b', (fun _ : Fin 1 => (0 : ZMod 3)) b = (fun _ : Fin 1 => (0 : ZMod 3)) b') :=
  residue_lemma (A := Fin 1) (B := Fin 1) (r := 3) (by decide) (fun _ => 0) (fun _ => 0) (by decide)

theorem diag_constant_sat :
    (fun _ : Fin 1 => (0 : ℤ)) (0 : Fin 1) - (fun _ : Fin 1 => (0 : ℤ)) (0 : Fin 1)
      = (fun _ : Fin 1 => (0 : ℤ)) (0 : Fin 1) - (fun _ : Fin 1 => (0 : ℤ)) (0 : Fin 1) :=
  diag_constant (A := Fin 1) (r := 3) (by decide) (fun _ => 0) (fun _ => 0)
    (by decide) (by decide) (by decide) (0 : Fin 1) (0 : Fin 1)

theorem transversal_corollary_sat :
    (2 + 1) ∣ ((0 : ℤ) - (0 + 0)) ∧ (0 : ℤ) = (2 + 1) * (0 - 0 - 0) + (0 + 0) :=
  transversal_corollary (q := 2) (s := 0) (e1 := 0) (e2 := 0) (x := 0) (by norm_num)

theorem homology_r_point_sat :
    (0 : ℤ) - 0 + 2 * 0 - 0 = 3 * 0 :=
  homology_r_point (q := 2) (r := 3) (x := 0) (V := 0) (s := 0) (u := 0) (k := 0) (by norm_num)

theorem homology_r_flag_sat :
    (0 : ℤ) + 0 - 0 - 0 - 0 = 3 * 0 :=
  homology_r_flag (q := 2) (r := 3) (x := 0) (U := 0) (V := 0) (N := 0) (s := 0) (t := 0)
    (u := 0) (v := 0) (k := 0) (by norm_num) (by norm_num) (by norm_num)

theorem homology_two_s_sat : 2 * (0 : ℤ) = 0 + 0 - 0 - 0 - 0 :=
  homology_two_s (a := 0) (b := 0) (u := 0) (v := 0) (N := 0) (s := 0) (by norm_num)

theorem involution_two_lines_sat :
    (0 : ℤ) = 0 + 0 - 0 - 0 - 0 :=
  involution_two_lines (q := 2) (x := 0) (e1 := 0) (e2 := 0) (t := 0) (tp := 0) (Cb := 0)
    (Ra := 0) (nPa := 0) (nQb := 0) (mAb := 0) (mBa := 0)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

theorem involution_parity_sat :
    ((0 : ℤ) - 0) = 2 * 0 ∧ ((0 : ℤ) - 0) % 2 = 0 :=
  involution_parity (t := 0) (T := 0) (s := 0) (by norm_num)

end PG25
