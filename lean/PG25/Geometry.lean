import PG25.Basic

/-!
# Lemma 5.5 — a quadrangle from five points

In the abstract incidence setup: if `A` has at least five points and no line contains four of
them, then `A` contains four points no three of which are collinear (a quadrangle). Dually, four
points with no three collinear are a quadrangle.

* `quadrangle_of_five` is the first clause of Lemma 5.5.
* `quadrangle_of_four` is the second clause.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false

namespace PG25

open Finset

variable {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P] [DecidableEq L]

/-- no line contains three of the four points -/
def IsQuad (S : Setup (P := P) (L := L)) (B : Finset P) : Prop :=
  B.card = 4 ∧ ∀ l : L, (B.filter (fun P => S.Inc P l)).card ≤ 2

lemma quadrangle_of_five (S : Setup (P := P) (L := L)) (A : Finset P)
    (h5 : 5 ≤ A.card) (hno4 : ∀ l : L, (A.filter (fun P => S.Inc P l)).card ≤ 3) :
    ∃ B : Finset P, B ⊆ A ∧ IsQuad S B := by
  classical
  by_cases hcase : ∀ l : L, (A.filter (fun P => S.Inc P l)).card ≤ 2
  · obtain ⟨B, hBsub, hBcard⟩ := Finset.exists_subset_card_eq (s := A) (n := 4) (by omega)
    refine ⟨B, hBsub, hBcard, fun l => ?_⟩
    have hle := Finset.card_le_card
      (Finset.filter_subset_filter (fun P => S.Inc P l) hBsub)
    exact le_trans hle (hcase l)
  · push_neg at hcase
    obtain ⟨l0, hl0⟩ := hcase
    have hl0le : (A.filter (fun P => S.Inc P l0)).card ≤ 3 := hno4 l0
    have hl0eq : (A.filter (fun P => S.Inc P l0)).card = 3 := by omega
    set Lset : Finset P := A.filter (fun P => S.Inc P l0) with hLset
    obtain ⟨a, b, c, hab, hac, hbc, hLset_eq⟩ := Finset.card_eq_three.mp hl0eq
    -- the three points are in A and on l0
    have haL : a ∈ Lset := by rw [hLset_eq]; simp
    have hbL : b ∈ Lset := by rw [hLset_eq]; simp
    have hcL : c ∈ Lset := by rw [hLset_eq]; simp
    have haA : a ∈ A := (Finset.mem_filter.mp haL).1
    have hbA : b ∈ A := (Finset.mem_filter.mp hbL).1
    have hcA : c ∈ A := (Finset.mem_filter.mp hcL).1
    have ha0 : S.Inc a l0 := (Finset.mem_filter.mp haL).2
    have hb0 : S.Inc b l0 := (Finset.mem_filter.mp hbL).2
    have hc0 : S.Inc c l0 := (Finset.mem_filter.mp hcL).2
    -- two points off l0
    have hsub : Lset ⊆ A := Finset.filter_subset _ _
    have hinter : Lset ∩ A = Lset := Finset.inter_eq_left.mpr hsub
    have hdiffcard : (A \ Lset).card = A.card - 3 := by
      rw [Finset.card_sdiff, hinter, hl0eq]
    have hdiff2 : 2 ≤ (A \ Lset).card := by omega
    obtain ⟨D, hDsub, hDcard⟩ := Finset.exists_subset_card_eq (s := A \ Lset) (n := 2) hdiff2
    obtain ⟨d, e, hde, hD_eq⟩ := Finset.card_eq_two.mp hDcard
    have hdD : d ∈ A \ Lset := hDsub (by rw [hD_eq]; simp)
    have heD : e ∈ A \ Lset := hDsub (by rw [hD_eq]; simp)
    have hdA : d ∈ A := (Finset.mem_sdiff.mp hdD).1
    have heA : e ∈ A := (Finset.mem_sdiff.mp heD).1
    have hdL : d ∉ Lset := (Finset.mem_sdiff.mp hdD).2
    have heL : e ∉ Lset := (Finset.mem_sdiff.mp heD).2
    have hd0 : ¬ S.Inc d l0 := fun hh => hdL (Finset.mem_filter.mpr ⟨hdA, hh⟩)
    have he0 : ¬ S.Inc e l0 := fun hh => heL (Finset.mem_filter.mpr ⟨heA, hh⟩)
    -- the line through d and e
    obtain ⟨m0, hm0, huniq0⟩ := S.uniq_line d e hde
    have hm0d : S.Inc d m0 := hm0.1
    have hm0e : S.Inc e m0 := hm0.2
    have hm0ne : m0 ≠ l0 := by
      intro hh; rw [hh] at hm0d; exact hd0 hm0d
    -- at most one point of Lset on m0
    have hle1 : (Lset.filter (fun P => S.Inc P m0)).card ≤ 1 := by
      rw [Finset.card_le_one]
      intro x hx y hy
      simp only [Finset.mem_filter] at hx hy
      exact S.inter_le_one l0 m0 (Ne.symm hm0ne) x y
        (Finset.mem_filter.mp hx.1).2 hx.2 (Finset.mem_filter.mp hy.1).2 hy.2
    have hcomp : (Lset.filter (fun P => ¬ S.Inc P m0)).card
        = Lset.card - (Lset.filter (fun P => S.Inc P m0)).card := by
      have hfc := Finset.filter_card_add_filter_neg_card_eq_card (s := Lset) (p := fun P => S.Inc P m0)
      change (Lset.filter (fun P => S.Inc P m0)).card
        + (Lset.filter (fun P => ¬ S.Inc P m0)).card = Lset.card at hfc
      omega
    have hcomp2 : 2 ≤ (Lset.filter (fun P => ¬ S.Inc P m0)).card := by
      rw [hcomp, hl0eq]; omega
    obtain ⟨W, hWsub, hWcard⟩ := Finset.exists_subset_card_eq
      (s := Lset.filter (fun P => ¬ S.Inc P m0)) (n := 2) hcomp2
    obtain ⟨a', b', ha'b', hW_eq⟩ := Finset.card_eq_two.mp hWcard
    have ha'W : a' ∈ Lset.filter (fun P => ¬ S.Inc P m0) := hWsub (by rw [hW_eq]; simp)
    have hb'W : b' ∈ Lset.filter (fun P => ¬ S.Inc P m0) := hWsub (by rw [hW_eq]; simp)
    have ha'L : a' ∈ Lset := (Finset.mem_filter.mp ha'W).1
    have hb'L : b' ∈ Lset := (Finset.mem_filter.mp hb'W).1
    have ha'm0 : ¬ S.Inc a' m0 := (Finset.mem_filter.mp ha'W).2
    have hb'm0 : ¬ S.Inc b' m0 := (Finset.mem_filter.mp hb'W).2
    have ha'A : a' ∈ A := (Finset.mem_filter.mp ha'L).1
    have hb'A : b' ∈ A := (Finset.mem_filter.mp hb'L).1
    have ha'l0 : S.Inc a' l0 := (Finset.mem_filter.mp ha'L).2
    have hb'l0 : S.Inc b' l0 := (Finset.mem_filter.mp hb'L).2
    have ha'd : a' ≠ d := by
      intro h; rw [h] at ha'm0; exact ha'm0 hm0d
    have ha'e : a' ≠ e := by
      intro h; rw [h] at ha'm0; exact ha'm0 hm0e
    have hb'd : b' ≠ d := by
      intro h; rw [h] at hb'm0; exact hb'm0 hm0d
    have hb'e : b' ≠ e := by
      intro h; rw [h] at hb'm0; exact hb'm0 hm0e
    have hset : ({a', b', d, e} : Finset P) = insert a' (insert b' (insert d {e})) := rfl
    have hcard4 : ({a', b', d, e} : Finset P).card = 4 := by
      rw [Finset.card_insert_of_notMem (by simp [ha'b', ha'd, ha'e]),
        Finset.card_insert_of_notMem (by simp [hb'd, hb'e]),
        Finset.card_insert_of_notMem (by simp [hde]),
        Finset.card_singleton]
    refine ⟨{a', b', d, e}, ?_, hcard4, ?_⟩
    · intro x hx
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact ha'A
      · exact hb'A
      · exact hdA
      · exact heA
    · intro m
      have hsum : (({a', b', d, e} : Finset P).filter (fun P => S.Inc P m)).card
          = (if S.Inc a' m then 1 else 0) + (if S.Inc b' m then 1 else 0)
            + (if S.Inc d m then 1 else 0) + (if S.Inc e m then 1 else 0) := by
        rw [Finset.card_filter]
        rw [show ({a', b', d, e} : Finset P) = insert a' (insert b' (insert d {e})) from rfl]
        rw [Finset.sum_insert (by simp [ha'b', ha'd, ha'e]), Finset.sum_insert (by simp [hb'd, hb'e]),
          Finset.sum_insert (by simp [hde]), Finset.sum_singleton]
        ring
      rw [hsum]
      by_cases h1 : S.Inc a' m ∧ S.Inc b' m
      · have hml : m = l0 := by
          have h := S.uniq_line a' b' ha'b'
          exact (h.choose_spec.2 m ⟨h1.1, h1.2⟩).trans
            (h.choose_spec.2 l0 ⟨ha'l0, hb'l0⟩).symm
        rw [hml] at h1 ⊢
        rw [if_pos h1.1, if_pos h1.2, if_neg hd0, if_neg he0]
      · by_cases h2 : S.Inc d m ∧ S.Inc e m
        · have hmm : m = m0 := by
            have h := S.uniq_line d e hde
            exact (h.choose_spec.2 m ⟨h2.1, h2.2⟩).trans
              (h.choose_spec.2 m0 ⟨hm0d, hm0e⟩).symm
          rw [hmm] at h2 ⊢
          rw [if_pos h2.1, if_pos h2.2, if_neg ha'm0, if_neg hb'm0]
        · have hle_ab : (if S.Inc a' m then 1 else 0) + (if S.Inc b' m then 1 else 0) ≤ 1 := by
            by_cases hα : S.Inc a' m <;> by_cases hβ : S.Inc b' m
            · exact absurd ⟨hα, hβ⟩ h1
            · rw [if_pos hα, if_neg hβ]
            · rw [if_neg hα, if_pos hβ]
            · rw [if_neg hα, if_neg hβ] <;> norm_num
          have hle_de : (if S.Inc d m then 1 else 0) + (if S.Inc e m then 1 else 0) ≤ 1 := by
            by_cases hα : S.Inc d m <;> by_cases hβ : S.Inc e m
            · exact absurd ⟨hα, hβ⟩ h2
            · rw [if_pos hα, if_neg hβ]
            · rw [if_neg hα, if_pos hβ]
            · rw [if_neg hα, if_neg hβ] <;> norm_num
          omega

lemma quadrangle_of_four (S : Setup (P := P) (L := L)) (A : Finset P)
    (h4 : 4 ≤ A.card) (hno3 : ∀ l : L, (A.filter (fun P => S.Inc P l)).card ≤ 2) :
    ∃ B : Finset P, B ⊆ A ∧ IsQuad S B := by
  classical
  obtain ⟨B, hBsub, hBcard⟩ := Finset.exists_subset_card_eq (s := A) (n := 4) h4
  refine ⟨B, hBsub, hBcard, fun l => ?_⟩
  have hle := Finset.card_le_card (Finset.filter_subset_filter (fun P => S.Inc P l) hBsub)
  exact le_trans hle (hno3 l)

end PG25
