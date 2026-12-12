import Mathlib

def wishpool_target_prop : Prop :=
  let primePowerWeight := fun (p e : ℕ) =>
    if p = 2 then (-1 : ℤ) ^ e
    else if p % 4 = 1 then ((e : ℤ) + 1) * (-1 : ℤ) ^ e
    else if e % 2 = 0 then (-1 : ℤ) ^ (e / 2)
    else 0
  ∀ x : ℝ, (9 : ℝ) ≤ x →
    0 < Finset.sum (Finset.Icc (1 : ℕ) ⌊x⌋₊) (fun n =>
      (-1 : ℤ) ^ n *
        Finset.prod n.factorization.support (fun p => primePowerWeight p (n.factorization p)))
