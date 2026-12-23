import Mathlib.Data.Nat.Prime.Defs

def ashterSixPair (n p q : ℕ) : Prop :=
  p.Prime ∧ q.Prime ∧ (2 * p + 1).Prime ∧ (4 * q + 1).Prime ∧ p + q = 6 * n

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 0 < n → ∃ p q : ℕ, ashterSixPair n p q) →
  (∀ B : ℕ, ∃ p : ℕ, B < p ∧ p.Prime ∧ (2 * p + 1).Prime) ∧
  (∀ B : ℕ, ∃ q : ℕ, B < q ∧ q.Prime ∧ (4 * q + 1).Prime)
