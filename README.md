# palomar-weil-criterion

A Lean 4 / Mathlib proof of Weil's positivity criterion for the Riemann hypothesis, in the form
stated in [google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
as `RiemannHypothesis.weil_positivity_criterion`
(`FormalConjectures/Paper/RiemannHypothesisEquivalents.lean`).

This repository is a packaging of that one proof: the 67 modules it depends on, taken from
[QuantQJ/weil-gaussian-lean](https://github.com/QuantQJ/weil-gaussian-lean) at commit
`4c72ebdd5a530f2b1439dd09662f430ac305eac0` and ported to Lean's module system (`PORTING.md`), plus a
statement file and a file that checks the proof against it.

## What is proved

For `f : ℝ → ℝ` let

- `weilArchimedean f = (log(4π) + γ) f(0) + ∫_{x>0} (f(x) + f(-x) - 2 e^{-x/2} f(0)) e^{x/2} / (e^x - e^{-x}) dx`,
- `weilNonArchimedean p f = log p · ∑_{m≥1} p^{-m/2} (f(m log p) + f(-m log p))`,

and call `g : ℝ → ℝ` a test function if `∫ g(x) e^{x/2} dx = 0` and `∫ g(x) e^{-x/2} dx = 0`.

**Theorem** (`RiemannHypothesis.weil_positivity_criterion`). The Riemann hypothesis holds if and
only if, for every smooth compactly supported test function `g`, the function
`f = g ⋆ (x ↦ g(-x))` satisfies

`weilArchimedean f + ∑_{p prime} weilNonArchimedean p f ≤ 0`.

`RiemannHypothesis` is Mathlib's definition; `⋆` is Mathlib's convolution with respect to Lebesgue
measure. The three definitions and the statement are those of the formal-conjectures file at commit
`3c015386985e74819d9e30929dda3ed181f2d08e` (its lines 148-177). That file gives A. Connes, *The Riemann
Hypothesis: Past, Present and a Letter Through Time*, arXiv:2602.04022, §4, as its reference and
explains the choices made there: the additive form (via `x = e^u`) and real-valued test functions.
The criterion goes back to A. Weil, *Sur les "formules explicites" de la théorie des nombres
premiers*, Comm. Sém. Math. Univ. Lund, Tome Suppl. (1952), 252-265.

Both directions are proved, with no hypothesis beyond the statement. The theorem depends only on
the axioms `propext`, `Classical.choice` and `Quot.sound`.

## What is not proved

- `weil_positivity_criterion_rhs` of the same formal-conjectures file, which asserts the inequality
  itself for every test function. By the theorem above it is equivalent to the Riemann hypothesis.
  It is not proved here and nothing here claims it.
- The other criteria of that file (Robin, Lagarias, Li, Beurling-Nyman).
- Nothing here bears on whether the Riemann hypothesis is true.

## Files

| File | Content |
|---|---|
| `Challenge.lean` | The three definitions and the theorem statement, copied from formal-conjectures, with proof `sorry`. Imports only Mathlib. This is the statement file for the Palomar registry's Comparator. |
| `Solution.lean` | The same definitions and statement, proved by `FleetWeilCriterion.weil_positivity_criterion`. |
| `comparator.json` | Comparator configuration: `Challenge` against `Solution`, theorem `RiemannHypothesis.weil_positivity_criterion`. |
| `Statements.lean` | The same definitions, and the statement as a proposition `Statements.WeilPositivityCriterion`. Imports only Mathlib; contains no proof and no `sorry`. |
| `Verify.lean` | Proves `Statements.WeilPositivityCriterion` from the proof modules, proves that the definitions in `Statements.lean`, in `Solution.lean` and in the proof modules are equal, and prints the axioms. |
| `FleetWeilRH.lean` and 66 further modules | The proof (list in `PORTING.md`). |
| `formalization.yaml` | Metadata in the `formalization.yaml` v0.4 format. |
| `verification/` | Build log, axiom printout, source checks. |

`Challenge.lean` and `Statements.lean` state the same thing twice on purpose. `Challenge.lean`
follows the Comparator convention: a theorem of the upstream name, in the upstream namespace, with
a `sorry` to be filled by `Solution.lean`. `Statements.lean` records the claim as a definition of
type `Prop`, so that it can be read and compiled with no `sorry` and no proof file, and
`Verify.lean` can be checked against it. The single `sorry` in this repository is the one in
`Challenge.lean`.

## Outline of the proof

Write `ft g z = ∫ g(u) e^{izu} du` and `tρ = -i(ρ - 1/2)` for a nontrivial zero `ρ` of `ζ`.

1. `FleetWeilConvolution`: for smooth compactly supported real `g`, `f = g ⋆ g(-·)` is smooth and
   compactly supported, and `ft f z = ft g z · ft g (-z)`. The two test-function conditions say
   `ft g (∓i/2) = 0`.
2. An explicit formula for smooth compactly supported test functions, proved in the modules listed
   in `PORTING.md` from Mathlib's `riemannZeta` (contour integration of `ζ'/ζ`, zero counting via
   Jensen's formula, growth bounds for `ζ`, the functional equation and the digamma function).
3. `FleetWeilNonArch`, `FleetWeilArchimedean`: the prime and archimedean terms of that formula are
   `∑_p weilNonArchimedean p f` and `-weilArchimedean f` up to sign conventions.
4. `FleetWeilPositivity`: `∑_ρ ft g (tρ) · ft g (-tρ) = -(weilArchimedean f + ∑_p weilNonArchimedean p f)`,
   the sum over nontrivial zeros with multiplicity (`weil_explicit_formula`). Under the Riemann
   hypothesis every `tρ` is real and each term is `|ft g (tρ)|² ≥ 0`. This gives one direction.
5. `FleetWeilOffLine`, `FleetWeilRH`: conversely, assume the inequality for all test functions.
   For `h = φ/4 - φ''` with `φ` a smooth bump, and the translates `h(· - L) ± h(· + L)`, step 4
   gives `|Re ∑_ρ W(tρ) cos(tρ y)| ≤ Re ∑_ρ W(tρ)` for real `y`, where `W(z) = ft h z · ft h (-z)`.
   Integrating against `e^{-by²} cos(αy)` gives a lower bound for a sum of Gaussians evaluated at
   the points `±tρ`, uniform in `b ∈ (0, 1]`. If some zero were off the critical line, a suitable
   choice of the centre `α` makes one term dominate as `b → 0` and contradicts the bound.

## Build

Lean `v4.35.0` and Mathlib `v4.35.0` (`lean-toolchain`, `lake-manifest.json`); no other dependency.

```bash
lake exe cache get
lake build
```

`lake build` compiles every `.lean` file of the repository except the two print scripts in
`verification/`. `Verify.lean` prints the axioms of the theorem. `verification/README.md` records a
build.

## Other formal proofs

- C.-K. Lin, *Formalizing Weil's Explicit Formula and Positivity Criterion for the Riemann
  Hypothesis in Lean*, Zenodo, 2026-10-20, doi:10.5281/zenodo.23494393, formalises Weil's explicit
  formula and positivity criterion for a class of complex-valued test functions with finitely many
  exceptional points and exponential decay. That work predates this one. Its statement is a
  different formal statement from the one proved here; the two have not been compared in Lean.
- [ChironTheCentaur/rh-lab-rh-criteria](https://github.com/ChironTheCentaur/rh-lab-rh-criteria)
  contains another Lean proof of the same formal-conjectures statement (formal-conjectures pull
  request 8459). It has not been compared with this one.
- The source repository of this proof,
  [QuantQJ/weil-gaussian-lean](https://github.com/QuantQJ/weil-gaussian-lean), also contains
  criteria for the Riemann hypothesis on Gaussian test functions, which are not part of this
  repository.

## Authorship

James Campbell Ross Stuart Kerr (GitHub: QuantQJ). The Lean development was prepared with the assistance of AI
systems; every formal statement is checked by the Lean kernel. The port to the module system and
the packaging files of this repository were produced with an AI coding agent (Claude Code).

## Feedback

- If you know an earlier statement, proof or formalization of a result here, please [open an issue](https://github.com/QuantQJ/palomar-weil-criterion/issues/new) with the reference.
- Reports of an error, a gap in a proof, or a statement that does not say what this README claims are welcome the same way.

## License

Apache-2.0 (`LICENSE`). Third-party text is credited in `NOTICE`.
