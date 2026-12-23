import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# PG(3,q)-like incidence setup and Lemma 2.1

An abstract incidence structure with points `P` and lines `L` (no planes, no field): every line has
`q + 1` points, every point lies on `q² + q + 1` lines, two distinct points lie on a unique line,
two distinct lines share at most one point. A Cameron–Liebler line class is taken in its row-space
form: a line set `X` with rational weights `u` on the points whose line sums are the indicator of `X`
and whose total is `x`.

* `pencil_sum_identity` is the first sentence of Lemma 2.1.
* `converse_point_sums` is the second sentence of Lemma 2.1.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace PG25

open Finset

variable {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P] [DecidableEq L]

structure Setup where
  q : ℕ
  hq : 2 ≤ q
  inc : P → L → Bool
  card_line : ∀ l, (univ.filter (fun P => inc P l = true)).card = q + 1
  card_point : ∀ P, (univ.filter (fun l => inc P l = true)).card = q ^ 2 + q + 1
  uniq_line : ∀ P Q, P ≠ Q → ∃! l, inc P l = true ∧ inc Q l = true
  inter_le_one : ∀ l m, l ≠ m → ∀ P Q, inc P l = true → inc P m = true →
    inc Q l = true → inc Q m = true → P = Q

namespace Setup

variable (S : Setup (P := P) (L := L))

abbrev Inc (p : P) (l : L) : Prop := S.inc p l = true

/-- the points of the line `l` -/
def lnPts (l : L) : Finset P := univ.filter (fun P => S.Inc P l)

/-- the lines through the point `P` -/
def ptLines (P : P) : Finset L := univ.filter (fun l => S.Inc P l)

/-- the number `n_P` of lines of `X` through `P` -/
def nCount (X : Finset L) (P : P) : ℚ := ((X.filter (fun l => S.Inc P l)).card : ℚ)

/-- the line sum `∑_{P ∈ l} u_P` in `ℚ` -/
def lsumQ (u : P → ℚ) (l : L) : ℚ := ∑ P ∈ S.lnPts l, u P

/-- row-space form of a Cameron–Liebler line class of parameter `x`: weights `u` whose line sums
are the indicator of `X` and whose total is `x` -/
def IsCL (X : Finset L) (x : ℚ) : Prop :=
  ∃ u : P → ℚ, (∀ l, S.lsumQ u l = if l ∈ X then 1 else 0) ∧ ∑ P, u P = x

lemma mem_lnPts {l : L} {P : P} : P ∈ S.lnPts l ↔ S.Inc P l := by
  simp [lnPts, Inc]

lemma card_lines_through_eq_one {a b : P} (hab : a ≠ b) :
    (univ.filter (fun l : L => S.Inc a l ∧ S.Inc b l)).card = 1 := by
  obtain ⟨m, hm, huniq⟩ := S.uniq_line a b hab
  rw [Finset.card_eq_one]
  refine ⟨m, ?_⟩
  ext z
  simp only [mem_filter, mem_univ, true_and, mem_singleton]
  exact ⟨fun hz => huniq z hz, fun hz => hz ▸ hm⟩

/-- swap a sum over the lines through `a` and the points of each line -/
lemma sum_line_point_swap (a : P) (f : P → ℚ) :
    ∑ l ∈ S.ptLines a, ∑ P ∈ S.lnPts l, f P
      = ∑ P, ∑ l ∈ univ.filter (fun l : L => S.Inc a l ∧ S.Inc P l), f P := by
  classical
  have h1 : ∀ l : L, (if S.Inc a l then ∑ P ∈ S.lnPts l, f P else 0)
      = ∑ P, if S.Inc a l ∧ S.Inc P l then f P else 0 := by
    intro l
    by_cases ha : S.Inc a l
    · rw [if_pos ha, lnPts, Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro P _
      by_cases hP : S.Inc P l
      · rw [if_pos hP, if_pos ⟨ha, hP⟩]
      · rw [if_neg hP, if_neg (fun h => hP h.2)]
    · rw [if_neg ha]
      symm
      apply Finset.sum_eq_zero
      intro P _
      simp [ha]
  calc ∑ l ∈ S.ptLines a, ∑ P ∈ S.lnPts l, f P
      = ∑ l, if S.Inc a l then ∑ P ∈ S.lnPts l, f P else 0 := by
        rw [ptLines, Finset.sum_filter]
    _ = ∑ l, ∑ P, if S.Inc a l ∧ S.Inc P l then f P else 0 :=
        Finset.sum_congr rfl (fun l _ => h1 l)
    _ = ∑ P, ∑ l, if S.Inc a l ∧ S.Inc P l then f P else 0 := Finset.sum_comm
    _ = ∑ P, ∑ l ∈ univ.filter (fun l : L => S.Inc a l ∧ S.Inc P l), f P := by
        apply Finset.sum_congr rfl
        intro P _
        rw [Finset.sum_filter]

/-- **point count from the weights**: for a class with weights `u` and parameter `x`,
`n_P = q(q+1) u_P + x` -/
lemma nCount_eq_of_CL (X : Finset L) (x : ℚ) (u : P → ℚ)
    (hu : ∀ l, S.lsumQ u l = if l ∈ X then 1 else 0) (hx : ∑ P, u P = x) (a : P) :
    S.nCount X a = (S.q : ℚ) * (S.q + 1) * u a + x := by
  classical
  have hX : S.nCount X a = ∑ l ∈ S.ptLines a, S.lsumQ u l := by
    unfold nCount lsumQ
    have hf : X.filter (fun l => S.Inc a l) = (S.ptLines a).filter (fun l => l ∈ X) := by
      ext l; simp [ptLines]; tauto
    calc ((X.filter (fun l => S.Inc a l)).card : ℚ)
        = ∑ l ∈ (S.ptLines a).filter (fun l => l ∈ X), (1 : ℚ) := by
          rw [hf, Finset.sum_const, nsmul_eq_mul, mul_one]
      _ = ∑ l ∈ S.ptLines a, (if l ∈ X then (1 : ℚ) else 0) := by
          rw [Finset.sum_filter]
      _ = ∑ l ∈ S.ptLines a, S.lsumQ u l := by
          apply Finset.sum_congr rfl
          intro l _
          exact (hu l).symm
  rw [hX]
  simp only [lsumQ]
  rw [sum_line_point_swap]
  have hcard : ∀ P : P, (∑ l ∈ univ.filter (fun l : L => S.Inc a l ∧ S.Inc P l), u P)
      = u P * (if P = a then ((S.q : ℚ) ^ 2 + S.q + 1) else 1) := by
    intro P
    rw [Finset.sum_const, nsmul_eq_mul]
    by_cases hP : P = a
    · subst hP
      have hf : univ.filter (fun l : L => S.Inc P l ∧ S.Inc P l) = S.ptLines P := by
        ext l; simp [ptLines]
      rw [if_pos rfl, hf]
      have hc : (((S.ptLines P).card : ℕ) : ℚ) = ((S.q : ℚ) ^ 2 + S.q + 1) := by
        rw [show (S.ptLines P).card = S.q ^ 2 + S.q + 1 from S.card_point P]; push_cast; ring
      rw [hc]
      ring
    · rw [if_neg hP, card_lines_through_eq_one S (Ne.symm hP)]
      norm_num
  have hsum2 : ∑ P, u P * (if P = a then ((S.q : ℚ) ^ 2 + S.q + 1) else 1)
      = u a * ((S.q : ℚ) ^ 2 + S.q + 1) + ∑ P ∈ univ.erase a, u P := by
    have hsa := Finset.sum_erase_add (univ : Finset P)
      (fun P => u P * (if P = a then ((S.q : ℚ) ^ 2 + S.q + 1) else 1)) (mem_univ a)
    rw [← hsa]
    dsimp only
    rw [if_pos rfl, add_comm]
    congr 1
    apply Finset.sum_congr rfl
    intro P hP
    rw [if_neg (Finset.ne_of_mem_erase hP)]
    ring
  have herase : ∑ P ∈ univ.erase a, u P = x - u a := by
    have h := Finset.sum_erase_add (univ : Finset P) u (mem_univ a)
    rw [hx] at h
    linarith
  calc ∑ P, ∑ l ∈ univ.filter (fun l : L => S.Inc a l ∧ S.Inc P l), u P
      = ∑ P, u P * (if P = a then ((S.q : ℚ) ^ 2 + S.q + 1) else 1) :=
        Finset.sum_congr rfl (fun P _ => hcard P)
    _ = u a * ((S.q : ℚ) ^ 2 + S.q + 1) + ∑ P ∈ univ.erase a, u P := hsum2
    _ = u a * ((S.q : ℚ) ^ 2 + S.q + 1) + (x - u a) := by rw [herase]
    _ = (S.q : ℚ) * (S.q + 1) * u a + x := by ring

/-- **Lemma 2.1, first part**: for a class `X` with parameter `x` and every line `m`,
`∑_{P ∈ m} n_P = (q+1) x + q (q+1) [m ∈ X]`. -/
theorem pencil_sum_identity (X : Finset L) (x : ℚ) (h : S.IsCL X x) (m : L) :
    ∑ P ∈ S.lnPts m, S.nCount X P
      = ((S.q : ℚ) + 1) * x + (S.q : ℚ) * ((S.q : ℚ) + 1) * (if m ∈ X then 1 else 0) := by
  obtain ⟨u, hu, hx⟩ := h
  have hterm : ∀ P ∈ S.lnPts m, S.nCount X P
      = (S.q : ℚ) * (S.q + 1) * u P + x :=
    fun P _ => S.nCount_eq_of_CL X x u hu hx P
  have hc : ((S.lnPts m).card : ℚ) = (S.q : ℚ) + 1 := by
    rw [lnPts, S.card_line m]; push_cast; ring
  calc ∑ P ∈ S.lnPts m, S.nCount X P
      = ∑ P ∈ S.lnPts m, ((S.q : ℚ) * (S.q + 1) * u P + x) := Finset.sum_congr rfl hterm
    _ = (S.q : ℚ) * (S.q + 1) * (∑ P ∈ S.lnPts m, u P)
          + ((S.lnPts m).card : ℚ) * x := by
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]
    _ = (S.q : ℚ) * (S.q + 1) * (if m ∈ X then 1 else 0) + ((S.q : ℚ) + 1) * x := by
        have hu' : ∑ P ∈ S.lnPts m, u P = if m ∈ X then 1 else 0 := hu m
        rw [hu', hc]
    _ = ((S.q : ℚ) + 1) * x + (S.q : ℚ) * ((S.q : ℚ) + 1) * (if m ∈ X then 1 else 0) := by ring

/-- **Lemma 2.1, second part**: integer point weights whose line sums are `(q+1)x` or
`(q+1)x + q(q+1)` give a class on the lines of larger sum. -/
theorem converse_point_sums (w : P → ℤ) (x : ℤ)
    (hw : ∀ l, (∑ P ∈ S.lnPts l, w P) = (S.q + 1 : ℤ) * x ∨
                (∑ P ∈ S.lnPts l, w P) = (S.q + 1 : ℤ) * x + (S.q : ℤ) * (S.q + 1)) :
    ∃ (X : Finset L) (u : P → ℚ),
      (∀ l, l ∈ X ↔ (∑ P ∈ S.lnPts l, w P) = (S.q + 1 : ℤ) * x + (S.q : ℤ) * (S.q + 1)) ∧
      (∀ l, S.lsumQ u l = if l ∈ X then 1 else 0) := by
  classical
  set X : Finset L := univ.filter
    (fun l => (∑ P ∈ S.lnPts l, w P) = (S.q + 1 : ℤ) * x + (S.q : ℤ) * (S.q + 1)) with hXdef
  set u : P → ℚ := fun P => ((w P : ℚ) - (x : ℚ)) / ((S.q : ℚ) * ((S.q : ℚ) + 1)) with hudef
  have hden : ((S.q : ℚ) * ((S.q : ℚ) + 1)) ≠ 0 := by
    have hq := S.hq
    have hq' : (0 : ℚ) < S.q := by exact_mod_cast (show 0 < S.q by omega)
    positivity
  refine ⟨X, u, ?_, ?_⟩
  · intro l
    rw [hXdef]
    simp
  · intro l
    have hl := hw l
    have hmem : l ∈ X ↔ (∑ P ∈ S.lnPts l, w P) = (S.q + 1 : ℤ) * x + (S.q : ℤ) * (S.q + 1) := by
      rw [hXdef]; simp
    have hq1 : ((S.q : ℚ) + 1) ≠ 0 := by positivity
    have hcast : ((∑ P ∈ S.lnPts l, w P : ℤ) : ℚ) = ∑ P ∈ S.lnPts l, (w P : ℚ) := by
      push_cast; ring
    have hsum : S.lsumQ u l
        = (((∑ P ∈ S.lnPts l, w P : ℤ) : ℚ) - ((S.q : ℚ) + 1) * x) / ((S.q : ℚ) * ((S.q : ℚ) + 1)) := by
      rw [lsumQ]
      change (∑ P ∈ S.lnPts l, ((w P : ℚ) - (x : ℚ)) / ((S.q : ℚ) * ((S.q : ℚ) + 1)))
        = (((∑ P ∈ S.lnPts l, w P : ℤ) : ℚ) - ((S.q : ℚ) + 1) * x) / ((S.q : ℚ) * ((S.q : ℚ) + 1))
      rw [← Finset.sum_div, hcast, Finset.sum_sub_distrib, Finset.sum_const]
      have hc : (S.lnPts l).card = S.q + 1 := S.card_line l
      rw [hc]
      ring
    rw [hsum]
    by_cases h : (∑ P ∈ S.lnPts l, w P) = (S.q + 1 : ℤ) * x + (S.q : ℤ) * (S.q + 1)
    · have hmeml : l ∈ X := hmem.mpr h
      have hnum : ((∑ P ∈ S.lnPts l, w P : ℤ) : ℚ) - ((S.q : ℚ) + 1) * x
          = (S.q : ℚ) * ((S.q : ℚ) + 1) := by
        rw [h]; push_cast; ring
      rw [if_pos hmeml, hnum]
      exact div_self hden
    · have hmeml : l ∉ X := fun hh => h (hmem.mp hh)
      rw [if_neg hmeml]
      rcases hl with hl | hl
      · have hnum : ((∑ P ∈ S.lnPts l, w P : ℤ) : ℚ) - ((S.q : ℚ) + 1) * x = 0 := by
          rw [hl]; push_cast; ring
        rw [hnum]; simp
      · exact absurd hl h

end Setup

end PG25
