import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.GroupTheory.GroupAction.FixedPoints
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-!
# Equation (2): the number of invariant copies of a class

For a finite group `G` acting on a finite set `X`, `g : G` and `Y : X`, the number of classes
equivalent to `Y` (points of the orbit of `Y`) fixed by `g` is `t * |C_G(g)| / |Stab(Y)|`, where
`t` is the number of elements of `Stab(Y)` conjugate to `g`.

The formal statement is the cleared-denominator form

  `|{h ∈ Stab(Y) : h conjugate to g}| * |C_G(g)|
     = |Stab(Y)| * |{Z in orbit(Y) : g · Z = Z}|`.

Two counting steps are proved:
* `conj_fiber_card`: `|{x : G : x⁻¹ g x ∈ H}| = |{h ∈ H : h conjugate to g}| · |C_G(g)|`;
* `orbit_fiber_card`: `|{x : G : x⁻¹ g x ∈ H}| = |{Z ∈ orbit(Y) : g · Z = Z}| · |H|`.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unreachableTactic false

namespace PG25

open Finset
open scoped Classical

variable {G X : Type*} [Group G] [MulAction G X] [Fintype G] [Fintype X]
  [DecidableEq G] [DecidableEq X]

/-- the `G`-elements `x` with `x⁻¹ g x ∈ H`, counted by the fibers of `x ↦ x⁻¹ g x` -/
lemma conj_fiber_card (H : Subgroup G) (g : G) :
    Nat.card {x : G // x⁻¹ * g * x ∈ H}
      = Nat.card {h : H // ∃ x : G, x⁻¹ * g * x = (h : G)}
        * Nat.card (Subgroup.centralizer ({g} : Set G)) := by
  classical
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  let f : G → G := fun x => x⁻¹ * g * x
  let C : Subgroup G := Subgroup.centralizer ({g} : Set G)
  let S0 : Finset G := univ.filter (fun x => f x ∈ H)
  let Cset : Finset G := univ.filter (fun c => c ∈ C)
  rw [Fintype.card_subtype (fun x : G => x⁻¹ * g * x ∈ H)]
  change S0.card = Fintype.card {h : H // ∃ x : G, x⁻¹ * g * x = (h : G)} * Fintype.card C
  have hCc : Fintype.card C = Cset.card := by
    rw [← Fintype.card_subtype (fun c : G => c ∈ C)]
  rw [hCc]
  have hfib : ∀ b ∈ S0.image f, (S0.filter (fun a => f a = b)).card = Cset.card := by
    intro b hb
    obtain ⟨x0, hx0S, rfl⟩ := Finset.mem_image.mp hb
    have hx0H : f x0 ∈ H := (Finset.mem_filter.mp hx0S).2
    have hset : S0.filter (fun a => f a = f x0) = Cset.image (fun c => c * x0) := by
      ext x
      simp only [S0, Cset, C, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
      constructor
      · intro ⟨hxS, hfx⟩
        refine ⟨x * x0⁻¹, ?_, by group⟩
        rw [Subgroup.mem_centralizer_iff]
        intro h hh
        rw [Set.mem_singleton_iff] at hh
        subst hh
        have hc := congrArg (fun t => x * t * x0⁻¹) hfx
        simpa [f, mul_assoc] using hc
      · intro ⟨c, hcC, hcx⟩
        have hcg : g * c = c * g := (Subgroup.mem_centralizer_iff.mp hcC) g (by simp)
        have hcomm : c⁻¹ * g * c = g := by
          calc c⁻¹ * g * c = c⁻¹ * (g * c) := by group
            _ = c⁻¹ * (c * g) := by rw [hcg]
            _ = g := by group
        have hfc : f (c * x0) = f x0 := by
          simp only [f]
          have hinv : (c * x0)⁻¹ = x0⁻¹ * c⁻¹ := mul_inv_rev c x0
          rw [hinv]
          calc x0⁻¹ * c⁻¹ * g * (c * x0)
              = x0⁻¹ * (c⁻¹ * g * c) * x0 := by group
            _ = x0⁻¹ * g * x0 := by rw [hcomm]
        refine ⟨?_, ?_⟩
        · show f x ∈ H
          rw [← hcx]
          rw [hfc]
          exact hx0H
        · show f x = f x0
          rw [← hcx]
          exact hfc
    rw [hset, Finset.card_image_of_injective]
    · exact fun c1 c2 h => by simpa using congrArg (fun z => z * x0⁻¹) h
  have hsum := Finset.card_eq_sum_card_fiberwise (f := f) (s := S0) (t := S0.image f)
    (fun a ha => Finset.mem_image_of_mem f ha)
  rw [hsum]
  rw [Finset.sum_congr rfl hfib, Finset.sum_const, smul_eq_mul]
  congr 1
  let Tset : Finset G := univ.filter (fun h => h ∈ H ∧ ∃ x : G, x⁻¹ * g * x = h)
  have himg : S0.image f = Tset := by
    ext h
    simp only [Tset, S0, f, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨x, hxH, rfl⟩
      exact ⟨hxH, x, rfl⟩
    · rintro ⟨hH, x, rfl⟩
      exact ⟨x, hH, rfl⟩
  rw [himg, ← Fintype.card_subtype (fun h : G => h ∈ H ∧ ∃ x : G, x⁻¹ * g * x = h)]
  apply Fintype.card_congr
  exact
    { toFun := fun h => ⟨⟨h.1, h.2.1⟩, h.2.2⟩
      invFun := fun h => ⟨h.1.1, h.1.2, h.2⟩
      left_inv := fun h => by ext; rfl
      right_inv := fun h => by ext; rfl }

/-- the same set of `x`, counted by the orbit point `x • Y` -/
lemma orbit_fiber_card (Y : X) (g : G) :
    Nat.card {x : G // x⁻¹ * g * x ∈ MulAction.stabilizer G Y}
      = Nat.card {Z : X // (∃ x : G, x • Y = Z) ∧ g • Z = Z}
        * Nat.card (MulAction.stabilizer G Y) := by
  classical
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  let H := MulAction.stabilizer G Y
  let φ : G → X := fun x => x • Y
  let Fset : Finset X := univ.filter (fun Z : X => (∃ x : G, x • Y = Z) ∧ g • Z = Z)
  let S1 : Finset G := univ.filter (fun x => x⁻¹ * g * x ∈ H)
  rw [Fintype.card_subtype (fun x : G => x⁻¹ * g * x ∈ MulAction.stabilizer G Y)]
  rw [Fintype.card_subtype (fun Z : X => (∃ x : G, x • Y = Z) ∧ g • Z = Z)]
  change S1.card = Fset.card * Fintype.card H
  have hfib : ∀ b ∈ S1.image φ, (S1.filter (fun a => φ a = b)).card = Fintype.card H := by
    intro b hb
    obtain ⟨x0, hx0S, rfl⟩ := Finset.mem_image.mp hb
    have hx0H : x0⁻¹ * g * x0 ∈ H := (Finset.mem_filter.mp hx0S).2
    have hset : S1.filter (fun a => φ a = φ x0) = univ.filter (fun a : G => φ a = φ x0) := by
      ext a
      simp only [S1, Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · intro h; exact h.2
      · intro h
        refine ⟨?_, h⟩
        have u : a⁻¹ * x0 ∈ H := by
          rw [MulAction.mem_stabilizer_iff]
          have := congrArg (fun z => a⁻¹ • z) h
          simpa [φ, mul_smul] using this.symm
        have h2 : a⁻¹ * g * a = (a⁻¹ * x0) * (x0⁻¹ * g * x0) * (a⁻¹ * x0)⁻¹ := by group
        rw [h2]
        exact H.mul_mem (H.mul_mem u hx0H) (H.inv_mem u)
    rw [hset, ← Fintype.card_subtype (fun a : G => φ a = φ x0)]
    apply Fintype.card_congr
    exact
      { toFun := fun a => ⟨x0⁻¹ * a.1, by
          rw [MulAction.mem_stabilizer_iff]
          have ha2 : a.1 • Y = x0 • Y := a.2
          show (x0⁻¹ * a.1) • Y = Y
          rw [mul_smul, ha2]
          rw [← mul_smul]
          simp⟩
        invFun := fun h => ⟨x0 * h.1, by
          show (x0 * h.1) • Y = x0 • Y
          rw [mul_smul, (MulAction.mem_stabilizer_iff.mp h.2)]⟩
        left_inv := fun a => by ext; simp [mul_inv_cancel_left]
        right_inv := fun h => by ext; group }
  have hsum := Finset.card_eq_sum_card_fiberwise (f := φ) (s := S1) (t := S1.image φ)
    (fun a ha => Finset.mem_image_of_mem φ ha)
  have himg : S1.image φ = Fset := by
    ext Z
    simp only [S1, Fset, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and, φ, H]
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨⟨x, rfl⟩, ?_⟩
      have hfix : g • (x • Y) = x • Y := by
        have := congrArg (fun z => x • z) ((MulAction.mem_stabilizer_iff.mp hx))
        simpa [mul_smul] using this
      exact hfix
    · rintro ⟨⟨x, rfl⟩, hfix⟩
      refine ⟨x, ?_, rfl⟩
      rw [MulAction.mem_stabilizer_iff]
      have h2 := congrArg (fun z => x⁻¹ • z) hfix
      simpa [mul_smul] using h2
  rw [hsum]
  rw [Finset.sum_congr rfl hfib, Finset.sum_const, smul_eq_mul]
  rw [himg]

/-- **Equation (2)** (cleared denominators). -/
theorem invariant_copy_count (Y : X) (g : G) :
    Nat.card {h : MulAction.stabilizer G Y // ∃ x : G, x⁻¹ * g * x = (h : G)}
        * Nat.card (Subgroup.centralizer ({g} : Set G))
      = Nat.card (MulAction.stabilizer G Y)
        * Nat.card {Z : X // (∃ x : G, x • Y = Z) ∧ g • Z = Z} := by
  classical
  have h1 := conj_fiber_card (MulAction.stabilizer G Y) g
  have h2 := orbit_fiber_card Y g
  calc Nat.card {h : MulAction.stabilizer G Y // ∃ x : G, x⁻¹ * g * x = (h : G)}
          * Nat.card (Subgroup.centralizer ({g} : Set G))
      = Nat.card {x : G // x⁻¹ * g * x ∈ MulAction.stabilizer G Y} := h1.symm
    _ = Nat.card {Z : X // (∃ x : G, x • Y = Z) ∧ g • Z = Z}
          * Nat.card (MulAction.stabilizer G Y) := h2
    _ = Nat.card (MulAction.stabilizer G Y)
          * Nat.card {Z : X // (∃ x : G, x • Y = Z) ∧ g • Z = Z} := mul_comm _ _

end PG25
