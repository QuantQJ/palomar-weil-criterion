/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib
import FleetWeilRH

/-!
# Solution: Weil's positivity criterion for the Riemann hypothesis

The three definitions and the statement are the text of `Challenge.lean`. The proof is
`FleetWeilCriterion.weil_positivity_criterion` (module `FleetWeilRH`), whose statement uses
definitions with the same bodies in the namespace `FleetWeilCriterion`
(module `FleetWeilCriterion`); the two statements are definitionally equal.
-/

@[expose] public section

open Real MeasureTheory
open scoped ArithmeticFunction.sigma CompactlySupported Convolution ContDiff

namespace RiemannHypothesis

/-- The additive Archimedean factor appearing in the Weil criterion. -/
noncomputable def weilArchimedean (f : ℝ → ℝ) : ℝ :=
  ((4 * π).log + eulerMascheroniConstant) * f 0 +
    ∫ x in Set.Ioi 0, (f x + f (-x) - 2 * exp (-x / 2) * f 0) * exp (x / 2) / (exp x - exp (-x))

/-- The additive non-Archimedean factor appearing in the Weil criterion. -/
noncomputable def weilNonArchimedean (p : ℕ) (f : ℝ → ℝ) : ℝ :=
    log p * ∑' m : ℕ, exp (-(m + 1) * log p / 2) * (f ((m + 1) * log p) + f (-(m + 1) * log p))

/-- The additive condition on test functions: the two exponential moments
$\int g(x) e^{x/2}\,dx$ and $\int g(x) e^{-x/2}\,dx$ vanish. This is the property in [Co26] that
$\hat{g}(\pm i/2) = 0$, where $\hat{g}$ is the Mellin transform; after $x = e^u$, and with the
convention $\mathrm{ft}\, g(z) = \int g(u) e^{izu}\,du$, it says that the Fourier transform of $g$
vanishes at the imaginary arguments $z = \pm i/2$. -/
def IsTestFunction (g : ℝ → ℝ) : Prop := ∫ x, g x * exp (x / 2) = 0 ∧ ∫ x, g x * exp (-x / 2) = 0

/-- **Weil's Positivity Criterion**. The Riemann Hypothesis is equivalent to the non-positivity of
Weil factor sums on the convolution of test functions. In [Co26] this is expressed as
$$
  \sum_v W_v(g\star g^*) \leq 0
$$
for all compactly-supported smooth functions $g : \mathbb{R}_+^{\times} \to \mathbb{C}$ such that
the Mellin transform of $g$ vanishes at $\pm i / 2$, where $g^*(x) := \bar{g}(x^{-1})$ and $W_v$
are the multiplicative Weil factors defined in [Co26]. We formalise this as the corresponding
additive statement (via $x = e^u$), since convolution in mathlib is additive, and restrict to
real-valued test functions $g$, which suffices for the equivalence. -/
theorem weil_positivity_criterion :
    RiemannHypothesis ↔ ∀ g : C_c(ℝ, ℝ), ContDiff ℝ ∞ g → IsTestFunction g →
      weilArchimedean (g ⋆ fun x ↦ g (-x)) +
        ∑' p : Nat.Primes, weilNonArchimedean p (g ⋆ fun x ↦ g (-x)) ≤ 0 :=
  FleetWeilCriterion.weil_positivity_criterion

end RiemannHypothesis
