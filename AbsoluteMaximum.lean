import Axioms

open RealAnalysis

/-!
# The Absolute Maximum Theorem on a Closed Interval

Prove that every continuous function `f : R → R` on a nonempty closed interval
`[a, b]` (`a ≤ b`) is bounded above and attains an absolute maximum on `[a, b]`,
and deduce the corresponding absolute minimum corollary.
-/

def ClosedInterval (a b : R) (x : R) : Prop :=
  a ≤ x ∧ x ≤ b

/-- `f` is continuous at `c` relative to the domain `D`. -/
def ContinuousAtOn (f : R → R) (D : R → Prop) (c : R) : Prop :=
  ∀ ε : R, 0 < ε → ∃ δ : R, 0 < δ ∧
    ∀ x : R, D x → |x - c| < δ → |f x - f c| < ε

/-- `f` is continuous on the domain `D`. -/
def ContinuousOn (f : R → R) (D : R → Prop) : Prop :=
  ∀ c : R, D c → ContinuousAtOn f D c

/-- Image `{ f(x) | x ∈ D }` viewed as a subset predicate `R → Prop`. -/
def ImageOn (f : R → R) (D : R → Prop) : R → Prop :=
  fun y => ∃ x : R, D x ∧ f x = y

-- Sequence definitions used by the optional prerequisite `bolzano_weierstrass` below:
def Tendsto (a : Nat → R) (L : R) : Prop :=
  ∀ ε : R, 0 < ε → ∃ N : Nat, ∀ n : Nat, N ≤ n → |a n - L| < ε

def BoundedSeq (a : Nat → R) : Prop :=
  ∃ M : R, ∀ n : Nat, |a n| ≤ M

def StrictMonoIndex (φ : Nat → Nat) : Prop :=
  ∀ m n : Nat, m < n → φ m < φ n

/-! ### Optional Course Prerequisites (Instructor Toggle)
You may (but don't need to) use the Archimedean Property and Bolzano-Weierstrass. -/

axiom archimedean (x : R) : ∃ n : Nat, x < (n : R)
axiom bolzano_weierstrass {a : Nat → R} (hbdd : BoundedSeq a) :
    ∃ (φ : Nat → Nat) (L : R), StrictMonoIndex φ ∧ Tendsto (fun k => a (φ k)) L

/-- **(a) Boundedness Lemma:** A continuous function on `[a, b]` (`a ≤ b`) is
    bounded above on `[a, b]`. -/
theorem bounded_above_on_closedInterval {f : R → R} {a b : R}
    (hab : a ≤ b) (hf : ContinuousOn f (ClosedInterval a b)) :
    ∃ M : R, ∀ x : R, ClosedInterval a b x → f x ≤ M := by
  sorry

/-- **(b) Absolute Maximum Theorem:** If `a ≤ b` and `f` is continuous on `[a, b]`,
    then `f` attains its maximum value at some `c ∈ [a, b]`. -/
theorem absolute_maximum_theorem {f : R → R} {a b : R}
    (hab : a ≤ b) (hf : ContinuousOn f (ClosedInterval a b)) :
    ∃ c : R, ClosedInterval a b c ∧
      ∀ x : R, ClosedInterval a b x → f x ≤ f c := by
  sorry

/-- **(c) Absolute Minimum Corollary:** Under the same hypotheses, `f` also attains
    an absolute minimum on `[a, b]`. -/
theorem absolute_minimum_corollary {f : R → R} {a b : R}
    (hab : a ≤ b) (hf : ContinuousOn f (ClosedInterval a b)) :
    ∃ d : R, ClosedInterval a b d ∧
      ∀ x : R, ClosedInterval a b x → f d ≤ f x := by
  sorry

-- Axiom audit (should list no `sorryAx` when complete)
#print axioms bounded_above_on_closedInterval
#print axioms absolute_maximum_theorem
#print axioms absolute_minimum_corollary
