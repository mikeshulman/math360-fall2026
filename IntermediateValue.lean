import Axioms

open RealAnalysis

/-!
# The Intermediate Value Theorem
-/

def ClosedInterval (a b : R) (x : R) : Prop :=
  a ≤ x ∧ x ≤ b

def ContinuousAtOn (f : R → R) (D : R → Prop) (c : R) : Prop :=
  ∀ ε : R, 0 < ε → ∃ δ : R, 0 < δ ∧
    ∀ x : R, D x → |x - c| < δ → |f x - f c| < ε

def ContinuousOn (f : R → R) (D : R → Prop) : Prop :=
  ∀ c : R, D c → ContinuousAtOn f D c

/-- **(a) Bolzano's Zero-Crossing Theorem:** If `a ≤ b`, `f` is continuous on `[a, b]`,
    `f a ≤ 0`, and `0 ≤ f b`, then `f c = 0` for some `c ∈ [a, b]`. -/
theorem bolzano_zero_crossing {f : R → R} {a b : R}
    (hab : a ≤ b) (hf : ContinuousOn f (ClosedInterval a b))
    (hfa : f a ≤ 0) (hfb : 0 ≤ f b) :
    ∃ c : R, ClosedInterval a b c ∧ f c = 0 := by
  sorry

/-- **(b) Ordered IVT (`f a ≤ u ≤ f b`):** `f` attains every intermediate value `u`
    between `f a` and `f b`. -/
theorem intermediate_value_le {f : R → R} {a b u : R}
    (hab : a ≤ b) (hf : ContinuousOn f (ClosedInterval a b))
    (hau : f a ≤ u) (hub : u ≤ f b) :
    ∃ c : R, ClosedInterval a b c ∧ f c = u := by
  sorry

-- Axiom audit (should list no `sorryAx` when complete)
#print axioms bolzano_zero_crossing
#print axioms intermediate_value_le
