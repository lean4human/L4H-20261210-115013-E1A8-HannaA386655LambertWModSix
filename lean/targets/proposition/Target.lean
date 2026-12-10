import Mathlib

open PowerSeries
open scoped BigOperators

noncomputable def a386655LambertW : ℚ⟦X⟧ :=
  mk fun m => if m = 0 then 0 else ((-(m : ℚ)) ^ (m - 1)) / (m.factorial : ℚ)

noncomputable def a386655Egf (q m : ℕ) : ℚ :=
  (m.factorial : ℚ) * ∑ n ∈ Finset.range (m + 1),
    coeff m ((C ((q : ℚ) ^ n) * X + a386655LambertW) ^ n) / (n.factorial : ℚ)

noncomputable def a386655Coefficient (m : ℕ) : ℚ := a386655Egf 2 m

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 6 ≤ n → ∃ z : ℤ,
    (z : ℚ) = a386655Coefficient n ∧
      z % 6 = ([1, 0, 3, 0, 3, 2] : List ℤ).getD ((n - 6) % 6) 0
