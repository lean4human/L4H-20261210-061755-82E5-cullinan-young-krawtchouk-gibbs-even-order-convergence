import Mathlib

open Polynomial

noncomputable def cullinanYoungGibbsLagrangeBasis (N i : ℕ) : ℝ[X] :=
  ((Finset.range (N + 1)).erase i).prod fun j =>
    C (1 / ((i : ℝ) - (j : ℝ))) * (X - C ((j : ℝ) - (N : ℝ) / 2))

noncomputable def cullinanYoungGibbsSignInterpolant (N : ℕ) : ℝ[X] :=
  (Finset.range (N + 1)).sum fun i =>
    C (if i < N / 2 then (-1 : ℝ) else if N / 2 < i then 1 else 0) *
      cullinanYoungGibbsLagrangeBasis N i

def wishpool_target_prop : Prop :=
  let f : ℕ → ℝ[X] := fun k => cullinanYoungGibbsSignInterpolant (2 * (k + 2))
  ∃ θ : ℕ → ℝ,
    let a : ℕ → ℝ := fun k => (f k).eval (θ k)
    (∀ k : ℕ, IsLeast {x : ℝ | 0 < x ∧ (f k).derivative.eval x = 0} (θ k)) ∧
    (∃ B : ℝ, ∀ k : ℕ, a k ≤ B) ∧
    (∃ L : ℝ, Filter.Tendsto a Filter.atTop (nhds L))
