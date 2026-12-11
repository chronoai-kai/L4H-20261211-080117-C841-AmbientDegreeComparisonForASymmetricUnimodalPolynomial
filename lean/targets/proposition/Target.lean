import Mathlib

open Polynomial

/-- Lemma (ambient degree): if $f$ has nonnegative, symmetric unimodal coefficients
(note.tex §2: $a_i = a_{d-i}$, and $a_i \le a_j$ whenever $0 \le i \le j$, $i+j \le d$) and
degree $d \le D$, then $[q^{D-r}]f \le [q^r]f$ for every $r \ge 0$ with $2r < D$. -/
def wishpool_target_prop : Prop :=
  ∀ (f : ℝ[X]) (D : ℕ),
    (∀ i : ℕ, 0 ≤ f.coeff i) →
    (∀ i : ℕ, i ≤ f.natDegree → f.coeff i = f.coeff (f.natDegree - i)) →
    (∀ i j : ℕ, i ≤ j → i + j ≤ f.natDegree → f.coeff i ≤ f.coeff j) →
    f.natDegree ≤ D →
    ∀ r : ℕ, 2 * r < D → f.coeff (D - r) ≤ f.coeff r
