import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.GCD
import Mathlib.Tactic

/-!
# The residue and arithmetic lemmas of Sections 4 and 5

* `residue_lemma` — the combinatorial core of Lemma 4.1: if `α a + β b ∈ {0, 1}` in `ZMod r`
  for all `a, b` and `r ≥ 3`, then `α` or `β` is constant.
* `diag_constant` — Lemma 4.3: two functions into `{0, 1}` whose difference is constant modulo `r`
  have constant difference.
* `transversal_corollary` — Corollary 4.2: `x = (q+1)|S| − q(e1 + e2)` gives
  `(q+1) ∣ x − (e1 + e2)`.
* `homology_r_point` (c) and `homology_r_flag` (a) — Lemma 4.5 (the same shape gives (b)); `involution_parity` (b) is below.
* `homology_two_s` — Lemma 5.3 (b).
* `involution_two_lines` — Lemma 5.1 (c) (the alternating sum).
* `int_dvd_small` — a small divisibility helper (`r ≥ 3` and `|d| ≤ 2` imply `d = 0`).
-/

set_option linter.unusedVariables false

namespace PG25

open Finset

/-- `r ≥ 3` and `|d| ≤ 2` and `r ∣ d` imply `d = 0`. -/
lemma int_dvd_small {r : ℕ} (hr : 3 ≤ r) {d : ℤ} (hd : (r : ℤ) ∣ d)
    (hlo : -2 ≤ d) (hhi : d ≤ 2) : d = 0 := by
  have hnat : r ∣ d.natAbs := by
    have h1 : Int.natAbs r ∣ d.natAbs := Int.natAbs_dvd_natAbs.mpr hd
    simpa using h1
  have hlt : d.natAbs < r := by
    have hle : d.natAbs ≤ 2 := by omega
    omega
  have hzero : d.natAbs = 0 := Nat.eq_zero_of_dvd_of_lt hnat hlt
  exact Int.natAbs_eq_zero.mp hzero

lemma zmod_three (r : ℕ) (hr : 3 ≤ r) :
    (1 : ZMod r) ≠ 0 ∧ (2 : ZMod r) ≠ 0 ∧ (2 : ZMod r) ≠ 1 ∧
      (-1 : ZMod r) ≠ 0 ∧ (-1 : ZMod r) ≠ 1 := by
  have h1 : (1 : ZMod r) ≠ 0 := by
    intro hh
    have hd : r ∣ 1 := (ZMod.natCast_eq_zero_iff 1 r).mp (by simpa using hh)
    have := Nat.le_of_dvd (by norm_num) hd
    omega
  have h2 : (2 : ZMod r) ≠ 0 := by
    intro hh
    have hd : r ∣ 2 := (ZMod.natCast_eq_zero_iff 2 r).mp hh
    have := Nat.le_of_dvd (by norm_num) hd
    omega
  have h21 : (2 : ZMod r) ≠ 1 := by
    intro hh
    have hh2 : ((2 : ℕ) : ZMod r) = ((1 : ℕ) : ZMod r) := by simpa using hh
    have hmod := (ZMod.natCast_eq_natCast_iff 2 1 r).mp hh2
    change 2 % r = 1 % r at hmod
    rw [Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at hmod
    omega
  have hneg : (-1 : ZMod r) = ((r - 1 : ℕ) : ZMod r) := by
    rw [Nat.cast_sub (by omega : 1 ≤ r), ZMod.natCast_self]
    ring
  have hn0 : (-1 : ZMod r) ≠ 0 := by
    intro hh
    rw [hneg] at hh
    have hd : r ∣ (r - 1) := (ZMod.natCast_eq_zero_iff (r - 1) r).mp hh
    have := Nat.le_of_dvd (by omega : 0 < r - 1) hd
    omega
  have hn1 : (-1 : ZMod r) ≠ 1 := by
    intro hh
    rw [hneg] at hh
    have hh2 : ((r - 1 : ℕ) : ZMod r) = ((1 : ℕ) : ZMod r) := by simpa using hh
    have hmod := (ZMod.natCast_eq_natCast_iff (r - 1) 1 r).mp hh2
    change (r - 1) % r = 1 % r at hmod
    rw [Nat.mod_eq_of_lt (by omega : r - 1 < r), Nat.mod_eq_of_lt (by omega)] at hmod
    omega
  exact ⟨h1, h2, h21, hn0, hn1⟩

/-- **Lemma 4.1, combinatorial core.** If `α a + β b ∈ {0, 1}` in `ZMod r` for all `a, b`,
and `r ≥ 3`, then `α` or `β` is constant. -/
theorem residue_lemma {A B : Type*} [Nonempty A] [Nonempty B]
    {r : ℕ} (hr : 3 ≤ r) (α : A → ZMod r) (β : B → ZMod r)
    (h : ∀ a b, α a + β b = 0 ∨ α a + β b = 1) :
    (∀ a a', α a = α a') ∨ (∀ b b', β b = β b') := by
  obtain ⟨h1ne, h2ne0, h2ne1, hneg0, hneg1⟩ := zmod_three r hr
  by_contra hc
  push_neg at hc
  obtain ⟨a, a', ha⟩ := hc.1
  obtain ⟨b, b', hb⟩ := hc.2
  have hx := h a b
  have hy := h a' b
  have hz := h a b'
  have hw := h a' b'
  rcases hx with hx0 | hx1
  · -- x = 0
    have hy1 : α a' + β b = 1 := by
      rcases hy with hy0 | hy1
      · exfalso
        exact ha (add_right_cancel (by rw [hx0, hy0] : α a + β b = α a' + β b))
      · exact hy1
    have hz1 : α a + β b' = 1 := by
      rcases hz with hz0 | hz1
      · exfalso
        exact hb (add_left_cancel (by rw [hx0, hz0] : α a + β b = α a + β b'))
      · exact hz1
    have htwo : α a' + β b' = (2 : ZMod r) := by
      have heq : α a' + β b' = (α a' + β b) + (α a + β b') - (α a + β b) := by ring
      rw [heq, hy1, hz1, hx0]
      ring
    rcases hw with hw0 | hw1
    · rw [htwo] at hw0
      exact h2ne0 hw0
    · rw [htwo] at hw1
      exact h2ne1 hw1
  · -- x = 1
    have hy0 : α a' + β b = 0 := by
      rcases hy with hy0 | hy1
      · exact hy0
      · exfalso
        exact ha (add_right_cancel (by rw [hx1, hy1] : α a + β b = α a' + β b))
    have hz0 : α a + β b' = 0 := by
      rcases hz with hz0 | hz1
      · exact hz0
      · exfalso
        exact hb (add_left_cancel (by rw [hx1, hz1] : α a + β b = α a + β b'))
    have hmone : α a' + β b' = (-1 : ZMod r) := by
      have heq : α a' + β b' = (α a' + β b) + (α a + β b') - (α a + β b) := by ring
      rw [heq, hy0, hz0, hx1]
      ring
    rcases hw with hw0 | hw1
    · rw [hmone] at hw0
      exact hneg0 hw0
    · rw [hmone] at hw1
      exact hneg1 hw1

/-- **Lemma 4.3.** Two functions `a, b : A → ℤ` with values in `{0, 1}` whose difference
`a P − b P` is constant modulo `r ≥ 3` have constant difference. -/
theorem diag_constant {A : Type*} {r : ℕ} (hr : 3 ≤ r)
    (a b : A → ℤ) (ha : ∀ P, a P = 0 ∨ a P = 1) (hb : ∀ P, b P = 0 ∨ b P = 1)
    (h : ∀ P Q, ((a P - b P : ℤ) : ZMod r) = ((a Q - b Q : ℤ) : ZMod r)) :
    ∀ P Q, a P - b P = a Q - b Q := by
  intro P Q
  have hdvd : (r : ℤ) ∣ (a P - b P) - (a Q - b Q) := by
    have hz : ((((a P - b P) - (a Q - b Q) : ℤ)) : ZMod r) = 0 := by
      rw [Int.cast_sub, h P Q, sub_self]
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ r).mp hz
  have hlo : -2 ≤ (a P - b P) - (a Q - b Q) := by
    rcases ha P with h1 | h1 <;> rcases hb P with h2 | h2 <;>
      rcases ha Q with h3 | h3 <;> rcases hb Q with h4 | h4 <;> simp [h1, h2, h3, h4]
  have hhi : (a P - b P) - (a Q - b Q) ≤ 2 := by
    rcases ha P with h1 | h1 <;> rcases hb P with h2 | h2 <;>
      rcases ha Q with h3 | h3 <;> rcases hb Q with h4 | h4 <;> simp [h1, h2, h3, h4]
  have hzero := int_dvd_small hr hdvd hlo hhi
  omega

/-- **Corollary 4.2, arithmetic.** `x = (q+1) s − q (e1 + e2)` implies
`(q+1) ∣ x − (e1 + e2)` and `x = (q+1) (s − e1 − e2) + (e1 + e2)`. -/
theorem transversal_corollary {q s e1 e2 x : ℤ}
    (h : x = (q + 1) * s - q * (e1 + e2)) :
    (q + 1) ∣ (x - (e1 + e2)) ∧ x = (q + 1) * (s - e1 - e2) + (e1 + e2) := by
  constructor
  · refine ⟨s - e1 - e2, ?_⟩
    rw [h]; ring
  · rw [h]; ring

/-- **Lemma 4.5 (c)** (and its dual (b)): `x − |V| + (q+1) s = s + u + r k` gives
`x − |V| + q s − u = r k`. -/
theorem homology_r_point {q r x V s u k : ℤ}
    (h : x - V + (q + 1) * s = s + u + r * k) :
    x - V + q * s - u = r * k := by
  linarith

/-- **Lemma 4.5 (a)**: from the two power-counting identities and the pencil identity for a flag,
`s + t − u − v − N = r k`. -/
theorem homology_r_flag {q r x U V N s t u v k : ℤ}
    (hq : (q : ℤ) + 1 ≠ 0)
    (hN : x = U + V - (q + 1) * N)
    (hpen : (x - V + (q + 1) * s) + (x - U + (q + 1) * t)
      = x + (q + 1) * (v + u + r * k)) :
    s + t - u - v - N = r * k := by
  have hmain : (q + 1) * (s + t - u - v - N) = (q + 1) * (r * k) := by
    rw [hN] at hpen
    linarith
  exact mul_left_cancel₀ hq hmain

/-- **Lemma 5.3 (b)**: `2 s = a + b − u − v − N`. -/
theorem homology_two_s {a b u v N s : ℤ}
    (h : a + b - u - v - N = 2 * s) : 2 * s = a + b - u - v - N := h.symm

/-- **Lemma 5.1 (c)**, the alternating sum of the four pencil identities. -/
theorem involution_two_lines {q x e1 e2 t tp Cb Ra nPa nQb mAb mBa : ℤ}
    (hq : (q : ℤ) + 1 ≠ 0)
    (h1 : nPa + mAb = x + (q + 1) * (e1 + t))
    (h2 : nQb + mAb = x + (q + 1) * Cb)
    (h3 : nPa + mBa = x + (q + 1) * Ra)
    (h4 : nQb + mBa = x + (q + 1) * (e2 + tp)) :
    tp = Ra + Cb - t - e1 - e2 := by
  have hmain : (q + 1) * (e1 + t - Cb) = (q + 1) * (Ra - e2 - tp) := by
    linarith
  have hEq : e1 + t - Cb = Ra - e2 - tp := mul_left_cancel₀ hq hmain
  linarith

/-- **Lemma 5.1 (b)**: the parity and the orbit number `s = (t − T)/2`. -/
theorem involution_parity {t T s : ℤ} (h : t = T + 2 * s) :
    (t - T) = 2 * s ∧ (t - T) % 2 = 0 := by
  constructor
  · linarith
  · omega

end PG25
