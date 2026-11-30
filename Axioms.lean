/-
  Axioms.lean
  Core Lean 4 (No Mathlib) — Axiomatic Complete Ordered Field R
-/

namespace RealAnalysis

/-! ## 1. Postulated Type `R` and Core Solver Instances -/

/-- The real numbers, postulated axiomatically as a complete ordered field. -/
axiom R : Type

axiom instLE : LE R
axiom instLT : LT R
attribute [instance] instLE instLT

/-- Field operations (`+`, `-`, `*`, `/`, `⁻¹`, numerals, `Nat`/`Int` casts, powers)
    and field axioms for `grobner` and `grind`. -/
axiom instField : Lean.Grind.Field R
attribute [instance] instField

/-- Total linear order on `R` and compatibility between `<` and `≤`. -/
axiom instLinearOrder : Std.IsLinearOrder R
axiom instLawfulOrderLT : Std.LawfulOrderLT R
attribute [instance] instLinearOrder instLawfulOrderLT

/-- Compatibility of `+` and `*` with `<` and `≤`, plus characteristic zero. -/
axiom instOrderedRing : Lean.Grind.OrderedRing R
axiom instIsCharPZero : Lean.Grind.IsCharP R 0
attribute [instance] instOrderedRing instIsCharPZero

/-- Support for decimal literals such as `(0.5 : R)`. -/
axiom instOfScientific : OfScientific R
attribute [instance] instOfScientific

axiom instLawfulOfScientific : Lean.Grind.LawfulOfScientific R
attribute [instance] instLawfulOfScientific

/-- Casts `(n : R)` from `Nat` and `(k : R)` from `Int`. (The `Lean.Grind` classes carry
    these as fields but do not register them as global instances.) -/
noncomputable instance instNatCast : NatCast R := Lean.Grind.Semiring.natCast
noncomputable instance instIntCast : IntCast R := Lean.Grind.Ring.intCast

/-- Classical decidability of `≤` and `<`, so `if x ≤ y then ... else ...` works on `R`. -/
noncomputable instance instDecidableLE : DecidableLE R := fun _ _ => Classical.propDecidable _
noncomputable instance instDecidableLT : DecidableLT R := fun _ _ => Classical.propDecidable _

noncomputable instance instInhabited : Inhabited R := ⟨0⟩

/-! ## 2. Named Ordered-Field Lemmas for Explicit Student Proofs -/

-- Field identities (also handled automatically by `grobner`)
theorem add_comm (a b : R) : a + b = b + a := by grobner
theorem add_assoc (a b c : R) : a + b + c = a + (b + c) := by grobner
theorem add_zero (a : R) : a + 0 = a := by grobner
theorem zero_add (a : R) : 0 + a = a := by grobner
theorem add_neg_cancel (a : R) : a + -a = 0 := by grobner
theorem neg_add_cancel (a : R) : -a + a = 0 := by grobner
theorem sub_eq_add_neg (a b : R) : a - b = a + -b := by grobner
theorem mul_comm (a b : R) : a * b = b * a := by grobner
theorem mul_assoc (a b c : R) : a * b * c = a * (b * c) := by grobner
theorem mul_one (a : R) : a * 1 = a := by grobner
theorem one_mul (a : R) : 1 * a = a := by grobner
theorem left_distrib (a b c : R) : a * (b + c) = a * b + a * c := by grobner
theorem right_distrib (a b c : R) : (a + b) * c = a * c + b * c := by grobner

theorem zero_ne_one : (0 : R) ≠ 1 := Lean.Grind.Field.zero_ne_one
theorem div_eq_mul_inv (a b : R) : a / b = a * b⁻¹ := Lean.Grind.Field.div_eq_mul_inv a b
theorem mul_inv_cancel {a : R} (h : a ≠ 0) : a * a⁻¹ = 1 := Lean.Grind.Field.mul_inv_cancel h
theorem inv_mul_cancel {a : R} (h : a ≠ 0) : a⁻¹ * a = 1 := Lean.Grind.Field.inv_mul_cancel h
theorem div_mul_cancel {a b : R} (h : b ≠ 0) : a / b * b = a := Lean.Grind.Field.div_mul_cancel h
theorem pow_zero (a : R) : a ^ 0 = 1 := Lean.Grind.Semiring.pow_zero a
theorem pow_succ (a : R) (n : Nat) : a ^ (n + 1) = a ^ n * a := Lean.Grind.Semiring.pow_succ a n

-- Linear order & additive monotonicity (also handled automatically by `grind only`)
theorem zero_lt_one : (0 : R) < 1 := Lean.Grind.OrderedRing.zero_lt_one
theorem le_refl (a : R) : a ≤ a := by grind only
theorem le_trans {a b c : R} (h₁ : a ≤ b) (h₂ : b ≤ c) : a ≤ c := by grind only
theorem le_antisymm {a b : R} (h₁ : a ≤ b) (h₂ : b ≤ a) : a = b := by grind only
theorem le_total (a b : R) : a ≤ b ∨ b ≤ a := by grind only
theorem lt_irrefl (a : R) : ¬ (a < a) := by grind only
theorem lt_trans {a b c : R} (h₁ : a < b) (h₂ : b < c) : a < c := by grind only
theorem lt_of_lt_of_le {a b c : R} (h₁ : a < b) (h₂ : b ≤ c) : a < c := by grind only
theorem lt_of_le_of_lt {a b c : R} (h₁ : a ≤ b) (h₂ : b < c) : a < c := by grind only
theorem lt_trichotomy (a b : R) : a < b ∨ a = b ∨ b < a := by grind only
theorem not_le {a b : R} : ¬ (a ≤ b) ↔ b < a := by grind only
theorem not_lt {a b : R} : ¬ (a < b) ↔ b ≤ a := by grind only
theorem add_le_add {a b c d : R} (h₁ : a ≤ b) (h₂ : c ≤ d) : a + c ≤ b + d := by grind only
theorem add_lt_add {a b c d : R} (h₁ : a < b) (h₂ : c < d) : a + c < b + d := by grind only

-- Multiplicative & division order lemmas (nonlinear — students apply these explicitly)
theorem mul_lt_mul_of_pos_left {a b c : R} (h : a < b) (hc : 0 < c) : c * a < c * b :=
  Lean.Grind.OrderedRing.mul_lt_mul_of_pos_left h hc

theorem mul_lt_mul_of_pos_right {a b c : R} (h : a < b) (hc : 0 < c) : a * c < b * c :=
  Lean.Grind.OrderedRing.mul_lt_mul_of_pos_right h hc

theorem mul_pos {a b : R} (ha : 0 < a) (hb : 0 < b) : 0 < a * b := by
  have h : a * 0 < a * b := mul_lt_mul_of_pos_left hb ha
  have h0 : a * 0 = 0 := by grobner
  rw [h0] at h
  exact h

theorem mul_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a * b := by
  rcases Classical.em (a = 0) with rfl | ha0
  · have h0 : (0 : R) * b = 0 := by grobner
    grind only
  · rcases Classical.em (b = 0) with rfl | hb0
    · have h0 : a * (0 : R) = 0 := by grobner
      grind only
    · have hab : 0 < a * b := mul_pos (by grind only) (by grind only)
      grind only

theorem mul_le_mul_of_nonneg_left {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) : c * a ≤ c * b := by
  have hsub : 0 ≤ b - a := by grind only
  have hprod : 0 ≤ c * (b - a) := mul_nonneg hc hsub
  have hexp : c * (b - a) = c * b - c * a := by grobner
  grind only

theorem mul_le_mul_of_nonneg_right {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) : a * c ≤ b * c := by
  have h1 : c * a ≤ c * b := mul_le_mul_of_nonneg_left h hc
  have ha : c * a = a * c := by grobner
  have hb : c * b = b * c := by grobner
  grind only

theorem inv_pos {a : R} (ha : 0 < a) : 0 < a⁻¹ := by
  apply Classical.byContradiction
  intro hnot
  have hle : a⁻¹ ≤ 0 := by grind only
  have hne : a ≠ 0 := by grind only
  have hmul : a * a⁻¹ ≤ a * 0 := mul_le_mul_of_nonneg_left hle (by grind only)
  have h1 : a * a⁻¹ = 1 := mul_inv_cancel hne
  have h0 : a * 0 = 0 := by grobner
  have h01 : (0 : R) < 1 := zero_lt_one
  grind only

theorem div_pos {a b : R} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  have hmul : 0 < a * b⁻¹ := mul_pos ha (inv_pos hb)
  rw [div_eq_mul_inv]
  exact hmul

theorem div_lt_iff {a b c : R} (hc : 0 < c) : a / c < b ↔ a < b * c := by
  have hc_ne : c ≠ 0 := by grind only
  have hcinv : 0 < c⁻¹ := inv_pos hc
  constructor
  · intro h
    have hm := mul_lt_mul_of_pos_right h hc
    rw [div_mul_cancel hc_ne] at hm
    exact hm
  · intro h
    have hm := mul_lt_mul_of_pos_right h hcinv
    have ha : a * c⁻¹ = a / c := (div_eq_mul_inv a c).symm
    have hb : b * c * c⁻¹ = b := by
      calc b * c * c⁻¹ = b * (c * c⁻¹) := by grobner
        _ = b * 1 := by rw [mul_inv_cancel hc_ne]
        _ = b := by grobner
    rw [ha, hb] at hm
    exact hm

theorem lt_div_iff {a b c : R} (hc : 0 < c) : a < b / c ↔ a * c < b := by
  have hc_ne : c ≠ 0 := by grind only
  have hcinv : 0 < c⁻¹ := inv_pos hc
  constructor
  · intro h
    have hm := mul_lt_mul_of_pos_right h hc
    rw [div_mul_cancel hc_ne] at hm
    exact hm
  · intro h
    have hm := mul_lt_mul_of_pos_right h hcinv
    have hb : b * c⁻¹ = b / c := (div_eq_mul_inv b c).symm
    have ha : a * c * c⁻¹ = a := by
      calc a * c * c⁻¹ = a * (c * c⁻¹) := by grobner
        _ = a * 1 := by rw [mul_inv_cancel hc_ne]
        _ = a := by grobner
    rw [ha, hb] at hm
    exact hm

theorem two_pos : (0 : R) < 2 := by
  have h01 : (0 : R) < 1 := zero_lt_one
  grind only

theorem half_pos {ε : R} (hε : 0 < ε) : 0 < ε / 2 :=
  div_pos hε two_pos

theorem add_halves (a : R) : a / 2 + a / 2 = a := by
  have h2 : (2 : R) ≠ 0 := by have := two_pos; grind only
  calc a / 2 + a / 2 = (a / 2) * 2 := by grobner
    _ = a := div_mul_cancel h2

/-! ## 3. Natural Number Cast Bridge (`(n : R)`) -/

theorem natCast_zero : ((0 : Nat) : R) = 0 :=
  (Lean.Grind.Semiring.ofNat_eq_natCast (α := R) 0).symm

theorem natCast_one : ((1 : Nat) : R) = 1 :=
  (Lean.Grind.Semiring.ofNat_eq_natCast (α := R) 1).symm

theorem natCast_succ (n : Nat) : ((n + 1 : Nat) : R) = (n : R) + 1 := by
  rw [← Lean.Grind.Semiring.ofNat_eq_natCast (α := R) (n + 1),
      Lean.Grind.Semiring.ofNat_succ (α := R) n,
      Lean.Grind.Semiring.ofNat_eq_natCast (α := R) n]

theorem natCast_nonneg (n : Nat) : (0 : R) ≤ (n : R) := by
  induction n with
  | zero => rw [natCast_zero]; grind only
  | succ n ih =>
    rw [natCast_succ]
    have h01 : (0 : R) < 1 := zero_lt_one
    grind only

theorem natCast_pos {n : Nat} (hn : 0 < n) : (0 : R) < (n : R) := by
  cases n with
  | zero => contradiction
  | succ k =>
    rw [natCast_succ]
    have hk : (0 : R) ≤ (k : R) := natCast_nonneg k
    have h01 : (0 : R) < 1 := zero_lt_one
    grind only

/-! ## 4. `min`, `max`, and Absolute Value `|x|` -/

noncomputable instance instMin : Min R where
  min a b := if a ≤ b then a else b

noncomputable instance instMax : Max R where
  max a b := if a ≤ b then b else a

theorem min_def (a b : R) : min a b = if a ≤ b then a else b := rfl
theorem max_def (a b : R) : max a b = if a ≤ b then b else a := rfl

theorem min_le_left (a b : R) : min a b ≤ a := by rw [min_def]; split <;> grind only
theorem min_le_right (a b : R) : min a b ≤ b := by rw [min_def]; split <;> grind only
theorem le_max_left (a b : R) : a ≤ max a b := by rw [max_def]; split <;> grind only
theorem le_max_right (a b : R) : b ≤ max a b := by rw [max_def]; split <;> grind only

theorem lt_min_iff {a b c : R} : c < min a b ↔ c < a ∧ c < b := by
  rw [min_def]; split <;> constructor <;> intro h <;> (try constructor) <;> grind only

theorem le_min_iff {a b c : R} : c ≤ min a b ↔ c ≤ a ∧ c ≤ b := by
  rw [min_def]; split <;> constructor <;> intro h <;> (try constructor) <;> grind only

theorem max_le_iff {a b c : R} : max a b ≤ c ↔ a ≤ c ∧ b ≤ c := by
  rw [max_def]; split <;> constructor <;> intro h <;> (try constructor) <;> grind only

theorem min_pos {a b : R} (ha : 0 < a) (hb : 0 < b) : 0 < min a b :=
  lt_min_iff.mpr ⟨ha, hb⟩

/-- Absolute value on `R`. -/
noncomputable def abs (x : R) : R :=
  if 0 ≤ x then x else -x

/-- Notation `|x|` for `abs x`. There must be NO space just inside the bars: write `|x - y|`,
    not `| x - y |`. (This keeps `|` free for pattern-matching alternatives such as
    `| 0 => ...`.) For nested absolute values, add parentheses: `|(|x| - |y|)|`. -/
scoped syntax:max atomic("|" noWs) term noWs "|" : term

macro_rules
  | `(|$x|) => `(abs $x)

/-- Display `abs x` as `|x|` in goals and error messages. -/
@[app_unexpander abs]
def abs.unexpander : Lean.PrettyPrinter.Unexpander
  | `($_ $x) =>
    match x with
    | `(|$_|) | `(-$_) | `(|$_| + $_) | `(|$_| - $_) | `(|$_| * $_) | `(|$_| / $_) =>
      `(|($x)|)
    | _ => `(|$x|)
  | _ => throw ()

theorem abs_of_nonneg {x : R} (h : 0 ≤ x) : |x| = x := by unfold abs; split <;> grind only
theorem abs_of_neg {x : R} (h : x < 0) : |x| = -x := by unfold abs; split <;> grind only
theorem abs_of_nonpos {x : R} (h : x ≤ 0) : |x| = -x := by unfold abs; split <;> grind only
theorem abs_zero : |(0 : R)| = 0 := by unfold abs; split <;> grind only
theorem abs_nonneg (x : R) : 0 ≤ |x| := by unfold abs; split <;> grind only
theorem le_abs_self (x : R) : x ≤ |x| := by unfold abs; split <;> grind only
theorem neg_le_abs_self (x : R) : -x ≤ |x| := by unfold abs; split <;> grind only
theorem abs_neg (x : R) : |-x| = |x| := by unfold abs; split <;> split <;> grind only
theorem abs_sub_comm (x y : R) : |x - y| = |y - x| := by unfold abs; split <;> split <;> grind only

theorem abs_lt {x ε : R} : |x| < ε ↔ -ε < x ∧ x < ε := by
  unfold abs; split <;> constructor <;> intro h <;> (try constructor) <;> grind only

theorem abs_le {x ε : R} : |x| ≤ ε ↔ -ε ≤ x ∧ x ≤ ε := by
  unfold abs; split <;> constructor <;> intro h <;> (try constructor) <;> grind only

theorem abs_sub_lt_iff {x y ε : R} : |x - y| < ε ↔ y - ε < x ∧ x < y + ε := by
  unfold abs; split <;> constructor <;> intro h <;> (try constructor) <;> grind only

/-- Triangle inequality: `|x + y| ≤ |x| + |y|`. -/
theorem abs_add_le (x y : R) : |x + y| ≤ |x| + |y| := by
  unfold abs; split <;> split <;> split <;> grind only

private theorem abs_mul_nonneg {x y : R} (hx : 0 ≤ x) (hy : 0 ≤ y) : |x * y| = |x| * |y| := by
  rw [abs_of_nonneg hx, abs_of_nonneg hy, abs_of_nonneg (mul_nonneg hx hy)]

theorem abs_mul (x y : R) : |x * y| = |x| * |y| := by
  rcases Classical.em (0 ≤ x) with hx | hx
  · rcases Classical.em (0 ≤ y) with hy | hy
    · exact abs_mul_nonneg hx hy
    · have hy' : 0 ≤ -y := by grind only
      have h1 : x * y = -(x * (-y)) := by grobner
      rw [h1, abs_neg, abs_mul_nonneg hx hy', abs_neg]
  · have hx' : 0 ≤ -x := by grind only
    rcases Classical.em (0 ≤ y) with hy | hy
    · have h1 : x * y = -((-x) * y) := by grobner
      rw [h1, abs_neg, abs_mul_nonneg hx' hy, abs_neg]
    · have hy' : 0 ≤ -y := by grind only
      have h1 : x * y = (-x) * (-y) := by grobner
      rw [h1, abs_mul_nonneg hx' hy', abs_neg, abs_neg]

/-! ## 5. Completeness Axiom (Least Upper Bound Property) -/

/-- `b` is an upper bound of the subset `S` (represented as a predicate `R → Prop`). -/
def IsUpperBound (S : R → Prop) (b : R) : Prop :=
  ∀ x, S x → x ≤ b

/-- `B` is a lower bound of the subset `S`. -/
def IsLowerBound (S : R → Prop) (B : R) : Prop :=
  ∀ x, S x → B ≤ x

/-- `s` is a least upper bound (supremum) of `S`. -/
def IsLUB (S : R → Prop) (s : R) : Prop :=
  IsUpperBound S s ∧ ∀ b, IsUpperBound S b → s ≤ b

/-- `i` is a greatest lower bound (infimum) of `S`. -/
def IsGLB (S : R → Prop) (i : R) : Prop :=
  IsLowerBound S i ∧ ∀ B, IsLowerBound S B → B ≤ i

/-- **Completeness Axiom:** Every nonempty subset of `R` that is bounded above
    has a least upper bound in `R`. -/
axiom completeness (S : R → Prop)
    (h_nonempty : ∃ x, S x)
    (h_bdd : ∃ b, IsUpperBound S b) :
    ∃ s, IsLUB S s

end RealAnalysis
