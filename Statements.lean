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

/-!
# Statements

The claim of this repository, stated with Mathlib notions only. No proofs.

The three definitions are copied, with their docstrings, from `google-deepmind/formal-conjectures`,
`FormalConjectures/Paper/RiemannHypothesisEquivalents.lean`, lines 148-160, at commit
`3c015386985e74819d9e30929dda3ed181f2d08e` (hence the licence header above).
`WeilPositivityCriterion` is the type of the theorem `weil_positivity_criterion` of that file
(lines 173-176). `RiemannHypothesis` is Mathlib's definition.

`Verify.lean` proves `Statements.WeilPositivityCriterion` from the proof modules and prints the
axioms used.
-/

@[expose] public section

open Real MeasureTheory
open scoped CompactlySupported Convolution ContDiff

namespace Statements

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

/-- **Weil's positivity criterion.** The Riemann hypothesis holds if and only if, for every smooth
compactly supported `g : ℝ → ℝ` with `∫ g(x) e^(x/2) dx = 0` and `∫ g(x) e^(-x/2) dx = 0`, the
function `f = g ⋆ g(-·)` satisfies `weilArchimedean f + ∑_p weilNonArchimedean p f ≤ 0`, the sum
being over the primes.

Source: `google-deepmind/formal-conjectures`,
`FormalConjectures/Paper/RiemannHypothesisEquivalents.lean`, theorem
`RiemannHypothesis.weil_positivity_criterion`, lines 162-177, whose reference is A. Connes,
*The Riemann Hypothesis: Past, Present and a Letter Through Time*, arXiv:2602.04022, §4. -/
def WeilPositivityCriterion : Prop :=
    RiemannHypothesis ↔ ∀ g : C_c(ℝ, ℝ), ContDiff ℝ ∞ g → IsTestFunction g →
      weilArchimedean (g ⋆ fun x ↦ g (-x)) +
        ∑' p : Nat.Primes, weilNonArchimedean p (g ⋆ fun x ↦ g (-x)) ≤ 0

end Statements
