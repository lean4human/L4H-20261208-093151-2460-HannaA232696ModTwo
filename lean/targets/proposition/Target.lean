import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.RingTheory.PowerSeries.Derivative

open PowerSeries

/-- Hanna's normalized equation in rational formal power series. -/
def hannaA232696IsSolution (A : PowerSeries ℚ) : Prop :=
  constantCoeff A = 1 ∧
    derivative (R := ℚ) A = subst (X * (derivative (R := ℚ) A)⁻¹) A

/-- The first congruence in the COMMENTS of OEIS A232696. -/
def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℚ, hannaA232696IsSolution A →
    ∃ a : ℕ → ℤ,
      (∀ n : ℕ, (n.factorial : ℚ) * coeff n A = (a n : ℚ)) ∧
      (∀ n : ℕ, 4 ≤ n → (2 : ℤ) ∣ a n)
