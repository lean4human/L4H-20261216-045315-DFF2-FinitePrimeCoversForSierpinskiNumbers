import Mathlib

def wishpool_target_prop : Prop :=
  ∀ t : ℕ, 0 < t → Odd t →
    (∀ n : ℕ, 0 < n → ¬ Nat.Prime (2 ^ n * t + 1)) →
    ∃ N : ℕ, 0 < N ∧ ∀ n : ℕ, 0 < n → 1 < Nat.gcd (2 ^ n * t + 1) N
