```lean
import Mathlib

open scoped BigOperators
open Classical

structure IncidenceStructure (P L : Type*) [Fintype P] [Fintype L] where
  inc : P → L → Prop
  q : ℕ
  hq : 2 ≤ q
  line_size : ∀ l : L, (Finset.univ.filter (fun p => inc p l)).card = q + 1
  point_deg : ∀ p : P, (Finset.univ.filter (fun l => inc p l)).card = q^2 + q + 1
  two_points : ∀ p₁ p₂ : P, p₁ ≠ p₂ → ∃! l : L, inc p₁ l ∧ inc p₂ l
  two_lines : ∀ l₁ l₂ : L, l₁ ≠ l₂ → (Finset.univ.filter (fun p => inc p l₁ ∧ inc p l₂)).card ≤ 1

def HasParameter {P L : Type*} [Fintype P] [Fintype L]
    (I : IncidenceStructure P L) (X : Finset L) (x : ℚ) : Prop :=
  ∃ u : P → ℚ,
    (∀ l : L, (∑ p ∈ Finset.univ.filter (fun p => I.inc p l), u p) = if l ∈ X then 1 else 0) ∧
    (∑ p : P, u p) = x

def numLinesThrough {P L : Type*} [Fintype P] [Fintype L]
    (I : IncidenceStructure P L) (X : Finset L) (p : P) : ℕ :=
  (X.filter (fun l => I.inc p l)).card

-- 1 (point sums)
theorem blind_1 {P L : Type*} [Fintype P] [Fintype L] (I : IncidenceStructure P L) :
    (∀ (X : Finset L) (x : ℚ), HasParameter I X x →
      ∀ l : L, (∑ p ∈ Finset.univ.filter (fun p => I.inc p l), (numLinesThrough I X p : ℚ)) =
        if l ∈ X then (I.q + 1 : ℚ) * x + (I.q : ℚ) * (I.q + 1 : ℚ) else (I.q + 1 : ℚ) * x) ∧
    (∀ (w : P → ℤ) (x : ℤ),
      (∀ l : L, (∑ p ∈ Finset.univ.filter (fun p => I.inc p l), w p) = (I.q + 1 : ℤ) * x ∨
                (∑ p ∈ Finset.univ.filter (fun p => I.inc p l), w p) = (I.q + 1 : ℤ) * x + (I.q : ℤ) * (I.q + 1 : ℤ)) →
      let X := Finset.univ.filter (fun l : L =>
        (∑ p ∈ Finset.univ.filter (fun p => I.inc p l), w p) = (I.q + 1 : ℤ) * x + (I.q : ℤ) * (I.q + 1 : ℤ))
      ∃ u : P → ℚ, ∀ l : L, (∑ p ∈ Finset.univ.filter (fun p => I.inc p l), u p) = if l ∈ X then 1 else 0) := by
  sorry

-- 2 (residue lemma)
theorem blind_2 {A B : Type*} [Fintype A] [Fintype B] [Nonempty A] [Nonempty B]
    (r : ℕ) (hr : 3 ≤ r) (alpha : A → ZMod r) (beta : B → ZMod r)
    (h : ∀ (a : A) (b : B), alpha a + beta b = 0 ∨ alpha a + beta b = 1) :
    (∀ a₁ a₂ : A, alpha a₁ = alpha a₂) ∨ (∀ b₁ b₂ : B, beta b₁ = beta b₂) := by
  sorry

-- 3 (transversal arithmetic)
theorem blind_3 (q s e1 e2 x : ℤ) (hx : x = (q + 1) * s - q * (e1 + e2)) :
    (q + 1 ∣ x - (e1 + e2)) ∧ x = (q + 1) * (s - e1 - e2) + (e1 + e2) := by
  sorry

-- 4 (difference constant)
theorem blind_4 {A : Type*} (r : ℕ) (hr : 3 ≤ r) (a b : A → ℤ)
    (ha : ∀ P : A, a P = 0 ∨ a P = 1) (hb : ∀ P : A, b P = 0 ∨ b P = 1)
    (hcong : ∀ P Q : A, (a P - b P) ≡ (a Q - b Q) [ZMOD (r : ℤ)]) :
    ∀ P Q : A, a P - b P = a Q - b Q := by
  sorry

-- 5 (homology divisibility)
theorem blind_5 :
    (∀ (q r x U V N s t u v k : ℤ),
      q + 1 ≠ 0 →
      x = U + V - (q + 1) * N →
      (x - V + (q + 1) * s) + (x - U + (q + 1) * t) = x + (q + 1) * (v + u + r * k) →
      s + t - u - v - N = r * k) ∧
    (∀ (q r x V s u k : ℤ),
      x - V + (q + 1) * s = s + u + r * k →
      x - V + q * s - u = r * k) := by
  sorry

-- 6 (involution identities)
theorem blind_6 :
    (∀ (q x e1 e2 t t' Cb Ra nPa nQb mAb mBa : ℤ),
      q + 1 ≠ 0 →
      nPa + mAb = x + (q + 1) * (e1 + t) →
      nQb + mAb = x + (q + 1) * Cb →
      nPa + mBa = x + (q + 1) * Ra →
      nQb + mBa = x + (q + 1) * (e2 + t') →
      t' = Ra + Cb - t - e1 - e2) ∧
    (∀ (t T s : ℤ),
      t = T + 2 * s →
      t - T = 2 * s ∧ Even (t - T)) := by
  sorry

-- 7 (orbit number)
theorem blind_7 (a b u v N s : ℤ) (h : a + b - u - v - N = 2 * s) :
    2 * s = a + b - u - v - N := by
  sorry

-- 8 (quadrangle)
theorem blind_8 {P L : Type*} [Fintype P] [Fintype L] (I : IncidenceStructure P L) (A : Finset P) :
    (5 ≤ A.card →
      (∀ l : L, (A.filter (fun p => I.inc p l)).card < 4) →
      ∃ B ⊆ A, B.card = 4 ∧ ∀ l : L, (B.filter (fun p => I.inc p l)).card ≤ 2) ∧
    (4 ≤ A.card →
      (∀ l : L, (A.filter (fun p => I.inc p l)).card < 3) →
      ∃ B ⊆ A, B.card = 4 ∧ ∀ l : L, (B.filter (fun p => I.inc p l)).card ≤ 2) := by
  sorry

-- 9 (invariant copies)
theorem blind_9 {G X : Type*} [Group G] [Fintype G] [Fintype X] [MulAction G X]
    (Y : X) (g : G) :
    let H := Finset.univ.filter (fun h : G => h • Y = Y)
    let C := Finset.univ.filter (fun c : G => c * g = g * c)
    let t := (H.filter (fun h : G => ∃ x : G, x * g * x⁻¹ = h)).card
    let m := (Finset.univ.filter (fun Z : X => (∃ x : G, x • Y = Z) ∧ g • Z = Z)).card
    t * C.card = H.card * m := by
  sorry
```

In Item 1, the sum of natural numbers $n_P$ is compared with an expression involving a rational parameter $x$, so $n_P$ was cast to $\mathbb{Q}$; in the converse clause, the text states that existence of $u$ with indicator line sums is what is meant by being a class, so this existence was formalized directly as the conclusion. In Item 4, $r \ge 3$ was typed as a natural number (matching Item 2) and cast to $\mathbb{Z}$ for modular congruence. In Item 5, the second sentence uses $q$ and $r$ without repeating their quantification from the first sentence, so they were quantified as integers in the second clause as well. In Item 8, "no line contains $k$ points of $A$" was formalized as every line intersecting $A$ in strictly fewer than $k$ points. In Item 9, the subgroup sizes, conjugacy count, and orbit fixed-point count were represented directly using `Finset.filter` cardinalities over the finite carrier types.