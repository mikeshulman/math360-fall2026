import Axioms

open RealAnalysis

/-!
# The Archimedean Property
-/

/-- **(a) Archimedean Property:** For every real number `x`, there is a natural
    number `n` strictly greater than `x`. -/
theorem archimedean (x : R) : ∃ n : Nat, x < (n : R) := by
  sorry


-- Axiom audit (should list no `sorryAx` when complete)
#print axioms archimedean
#print axioms archimedean_mul
#print axioms exists_inv_nat_lt
#print axioms eq_of_abs_sub_lt_inv_nat
