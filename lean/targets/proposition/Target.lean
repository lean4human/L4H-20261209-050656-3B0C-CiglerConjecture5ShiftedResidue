import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- The degree-`j` coefficient of the `r`th Catalan power, extended by zero
for negative indices. -/
def CiglerConjecture5ShiftedResidue.catalanPowerCoeff (r : ℕ) (j : ℤ) : ℚ :=
  if 0 ≤ j then
    (r : ℚ) / (2 * (j.toNat : ℚ) + r) * ((2 * j.toNat + r).choose j.toNat : ℚ)
  else 0

/-- The order-`N` Hankel determinant with integer shift `s`. -/
def CiglerConjecture5ShiftedResidue.shiftedHankel (r : ℕ) (s : ℤ) (N : ℕ) : ℚ :=
  (Matrix.of fun i j : Fin N => catalanPowerCoeff r ((i : ℤ) + j + s)).det

/-- Johann Cigler, arXiv:2308.07642v2, Conjecture 5, second identity of (18). -/
def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) (m : ℤ), 1 ≤ n → 1 ≤ k → -1 ≤ m → 0 < (k : ℤ) + m →
    let h := ((k : ℤ) + m).toNat
    let a := (1 + m).toNat
    (-1 : ℚ) ^ (n * h.choose 2) *
        CiglerConjecture5ShiftedResidue.shiftedHankel (2 * h) (-m) (h * n + a) =
      (-1 : ℚ) ^ a.choose 2 * (n + 1 : ℚ) ^ (k - 1)
