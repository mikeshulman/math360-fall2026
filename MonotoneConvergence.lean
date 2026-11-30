import Axioms

open RealAnalysis

/-!
# The Monotone Convergence Theorem for Sequences

Prove that every monotone sequence in `R` that is appropriately bounded converges.
-/

/-- `a` converges to `L`. -/
def Tendsto (a : Nat → R) (L : R) : Prop :=
  ∀ ε : R, 0 < ε → ∃ N : Nat, ∀ n : Nat, N ≤ n → |a n - L| < ε

/-- `a` converges to some limit in `R`. -/
def Convergent (a : Nat → R) : Prop :=
  ∃ L : R, Tendsto a L

/-- `a` is monotone non-decreasing (`m ≤ n → a m ≤ a n`). -/
def NonDecreasing (a : Nat → R) : Prop :=
  ∀ m n : Nat, m ≤ n → a m ≤ a n

/-- `a` is monotone non-increasing (`m ≤ n → a n ≤ a m`). -/
def NonIncreasing (a : Nat → R) : Prop :=
  ∀ m n : Nat, m ≤ n → a n ≤ a m

/-- `a` is bounded above in `R`. -/
def BoundedAboveSeq (a : Nat → R) : Prop :=
  ∃ M : R, ∀ n : Nat, a n ≤ M

/-- `a` is bounded below in `R`. -/
def BoundedBelowSeq (a : Nat → R) : Prop :=
  ∃ m : R, ∀ n : Nat, m ≤ a n

/-- **(a) Monotone Convergence Theorem (Non-Decreasing):** Every non-decreasing
    sequence that is bounded above converges in `R`. -/
theorem monotone_convergence_nonDecreasing {a : Nat → R}
    (hmono : NonDecreasing a) (hbdd : BoundedAboveSeq a) :
    Convergent a := by
  sorry

/-- **(b) Monotone Convergence Theorem (Non-Increasing):** Every non-increasing
    sequence that is bounded below converges in `R`. -/
theorem monotone_convergence_nonIncreasing {a : Nat → R}
    (hmono : NonIncreasing a) (hbdd : BoundedBelowSeq a) :
    Convergent a := by
  sorry

-- Axiom audit (should list no `sorryAx` when complete)
#print axioms monotone_convergence_nonDecreasing
#print axioms monotone_convergence_nonIncreasing
