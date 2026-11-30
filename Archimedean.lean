import Axioms

open RealAnalysis

/-!
# The Archimedean Property

Starting from the Completeness Axiom (`completeness` in `Axioms.lean`), prove that
the natural numbers are unbounded above in `R` and deduce three standard corollaries
used throughout Real Analysis.
-/

/-- **(a) Archimedean Property:** For every real number `x`, there is a natural
    number `n` strictly greater than `x`. -/
theorem archimedean (x : R) : ∃ n : Nat, x < (n : R) := by
  sorry

/-- **(b) Eudoxus–Archimedes Multiplicative Form:** Given `0 < a` and arbitrary `b`,
    some natural-number multiple of `a` exceeds `b`. -/
theorem archimedean_mul {a b : R} (ha : 0 < a) : ∃ n : Nat, b < (n : R) * a := by
  sorry

/-- **(c) Reciprocal Form:** For every `ε > 0`, there is a positive natural number `n`
    such that `1 / n < ε`. -/
theorem exists_inv_nat_lt {ε : R} (hε : 0 < ε) :
    ∃ n : Nat, 0 < n ∧ 1 / (n : R) < ε := by
  sorry

/-- **(d) Infinitesimal Rigidity:** If `|x - y| < 1 / n` for every positive natural
    number `n`, then `x = y`. -/
theorem eq_of_abs_sub_lt_inv_nat {x y : R}
    (h : ∀ n : Nat, 0 < n → |x - y| < 1 / (n : R)) : x = y := by
  sorry

-- Axiom audit (should list no `sorryAx` when complete)
#print axioms archimedean
#print axioms archimedean_mul
#print axioms exists_inv_nat_lt
#print axioms eq_of_abs_sub_lt_inv_nat
