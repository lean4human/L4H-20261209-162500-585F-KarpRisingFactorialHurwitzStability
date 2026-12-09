import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Pochhammer

open Polynomial
open scoped BigOperators

/-- The rising factorial polynomial in equation (3) of arXiv:1203.1482v1. -/
noncomputable def KarpRisingFactorial.Q (n : ℕ) (f : ℕ → ℝ) (α β : ℝ) : ℂ[X] :=
  ∑ k ∈ Finset.range (n + 1),
    C ((f k : ℂ) * (f (n - k) : ℂ) * (n.choose k : ℂ)) *
      (((ascPochhammer ℂ k).comp (X + C (α : ℂ))) *
          ((ascPochhammer ℂ (n - k)).comp (X + C (β : ℂ))) -
        ((ascPochhammer ℂ k).comp (X + C ((α + β : ℝ) : ℂ))) *
          ascPochhammer ℂ (n - k))

/-- Karp's Conjecture 2 of arXiv:1203.1482v1, p. 2. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (α : ℝ) (β : ℝ) (f : ℕ → ℝ),
    3 ≤ n →
    0 < α →
    0 < β →
    (∀ k : ℕ, k ≤ n → 0 ≤ f k) →
    (∃ k : ℕ, k ≤ n ∧ f k ≠ 0) →
    (∀ N : ℕ, 0 < N → N ≤ n → f N = 0 →
      ∀ k : ℕ, N ≤ k → k ≤ n → f k = 0) →
    (∀ k : ℕ, 1 ≤ k → k < n → f (k - 1) * f (k + 1) < (f k) ^ 2) →
    ∀ z : ℂ, (KarpRisingFactorial.Q n f α β).eval z = 0 → z.re < 0
