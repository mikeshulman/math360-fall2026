import Axioms

open RealAnalysis

/-!
# The Bolzano-Weierstrass Theorem

Prove that every bounded sequence in `R` has a convergent subsequence.

### Lean 4 Plumbing Note for Subsequence Construction
When defining an index sequence `φ : Nat → Nat` recursively from an existence proof
`h : ∃ m : Nat, P m`, Core Lean 4 provides:
- `Classical.choose h : Nat` (selects a witness `m` inside a `noncomputable def`)
- `Classical.choose_spec h : P (Classical.choose h)` (proves the selected `m` satisfies `P`)
-/

def Tendsto (a : Nat → R) (L : R) : Prop :=
  ∀ ε : R, 0 < ε → ∃ N : Nat, ∀ n : Nat, N ≤ n → |a n - L| < ε

def Convergent (a : Nat → R) : Prop :=
  ∃ L : R, Tendsto a L

def BoundedSeq (a : Nat → R) : Prop :=
  ∃ M : R, ∀ n : Nat, |a n| ≤ M

def NonDecreasing (a : Nat → R) : Prop :=
  ∀ m n : Nat, m ≤ n → a m ≤ a n

def NonIncreasing (a : Nat → R) : Prop :=
  ∀ m n : Nat, m ≤ n → a n ≤ a m

def BoundedAboveSeq (a : Nat → R) : Prop :=
  ∃ M : R, ∀ n : Nat, a n ≤ M

def BoundedBelowSeq (a : Nat → R) : Prop :=
  ∃ m : R, ∀ n : Nat, m ≤ a n

/-- A strictly increasing subsequence index map `φ 0 < φ 1 < φ 2 < ...`. -/
def StrictMonoIndex (φ : Nat → Nat) : Prop :=
  ∀ m n : Nat, m < n → φ m < φ n

/-- You may use the Archimedean Property or the Monotone Convergence Theorem. -/

axiom archimedean (x : R) : ∃ n : Nat, x < (n : R)
axiom monotone_convergence_nonDecreasing {a : Nat → R}
    (hmono : NonDecreasing a) (hbdd : BoundedAboveSeq a) : Convergent a
axiom monotone_convergence_nonIncreasing {a : Nat → R}
    (hmono : NonIncreasing a) (hbdd : BoundedBelowSeq a) : Convergent a

/-- **(a) Index Helper:** Stepwise strict growth `φ k < φ (k + 1)` implies `StrictMonoIndex φ`. -/
theorem strictMonoIndex_of_lt_succ {φ : Nat → Nat}
    (hstep : ∀ k : Nat, φ k < φ (k + 1)) : StrictMonoIndex φ := by
  sorry

/-- **(b) Index Helper:** If `φ : Nat → Nat` is strictly increasing, then `n ≤ φ n` for all `n`. -/
theorem id_le_of_strictMonoIndex {φ : Nat → Nat}
    (hφ : StrictMonoIndex φ) (n : Nat) : n ≤ φ n := by
  sorry

/-- **(c) Bolzano-Weierstrass Theorem:** Every bounded sequence in `R` has a
    convergent subsequence `fun k => a (φ k)`. -/
theorem bolzano_weierstrass {a : Nat → R} (hbdd : BoundedSeq a) :
    ∃ (φ : Nat → Nat) (L : R), StrictMonoIndex φ ∧ Tendsto (fun k => a (φ k)) L := by
  sorry

-- Axiom audit (should list no `sorryAx` when complete)
#print axioms strictMonoIndex_of_lt_succ
#print axioms id_le_of_strictMonoIndex
#print axioms bolzano_weierstrass
