# Port to Lean's module system

Source: https://github.com/QuantQJ/weil-gaussian-lean at commit
`4c72ebdd5a530f2b1439dd09662f430ac305eac0`, Lean `v4.35.0`, Mathlib `v4.35.0`
(revision `56a005855ea17e0b0958f73ec801ae140b0a1679`). Lean and Mathlib versions are unchanged here.

## What was copied

The import closure of the module `FleetWeilRH`, which contains
`FleetWeilCriterion.weil_positivity_criterion`: 67 modules, 17,256 lines in the source repository.
The closure was computed by following `import` lines from `FleetWeilRH`, ignoring `Mathlib`.
No other file of the source repository is included. `lake build` compiles every `.lean` file of
this repository, so a missing module would be a build error.

| Module | Lines in source |
|---|---|
| `ContourShift` | 380 |
| `ExpSumLowerBound` | 153 |
| `ExplicitFormula` | 201 |
| `ExplicitFormulaZeroSide` | 418 |
| `FiniteZeros` | 104 |
| `FleetDigammaGrowth` | 161 |
| `FleetDigammaSeries` | 204 |
| `FleetFourierNormalization` | 62 |
| `FleetGammaConjugation` | 44 |
| `FleetGammaContour` | 131 |
| `FleetGammaContourLimit` | 181 |
| `FleetGammaDuplication` | 65 |
| `FleetGammaFiniteProduct` | 88 |
| `FleetGammaGrowth` | 73 |
| `FleetGammaIdentification` | 58 |
| `FleetGammaKernel` | 82 |
| `FleetGammaPole` | 159 |
| `FleetGammaReflection` | 62 |
| `FleetKernelGrowth` | 50 |
| `FleetSeparatedExplicitFormula` | 59 |
| `FleetStandardExplicitFormula` | 80 |
| `FleetTangentBound` | 61 |
| `FleetWeilArchimedean` | 824 |
| `FleetWeilConvolution` | 219 |
| `FleetWeilCriterion` | 76 |
| `FleetWeilNonArch` | 94 |
| `FleetWeilOffLine` | 464 |
| `FleetWeilPositivity` | 129 |
| `FleetWeilRH` | 672 |
| `FunctionalEqLogDeriv` | 128 |
| `GammaExplicitFormula` | 213 |
| `GaussianTest` | 649 |
| `GaussianTraceFormula` | 386 |
| `HorizontalDecay` | 126 |
| `HorizontalVanishingSeq` | 322 |
| `Jensen` | 696 |
| `LeftLineBound` | 363 |
| `LogDerivResidue` | 104 |
| `LogDerivSegmentBound` | 801 |
| `OffLineDetection` | 471 |
| `PartialFractions` | 474 |
| `PrimeSideLaplace` | 298 |
| `PrincipalPartDischarge` | 484 |
| `RealSideBound` | 126 |
| `RectangleResidue` | 166 |
| `RectangleWinding` | 212 |
| `Reduction` | 216 |
| `Residue` | 177 |
| `SegmentBoundUnconditional` | 70 |
| `SegmentIntegrability` | 289 |
| `TestFunctions` | 464 |
| `TraceInterface` | 146 |
| `TraceRealizationRH` | 75 |
| `ZeroAvoidingHeights` | 149 |
| `ZeroDensity` | 635 |
| `ZeroDensityUnconditional` | 72 |
| `ZeroSumConvergence` | 191 |
| `ZeroSumLimit` | 800 |
| `ZeroSymmetry` | 117 |
| `ZerosCountable` | 118 |
| `ZetaConj` | 164 |
| `ZetaGrowth` | 654 |
| `ZetaGrowthEM3` | 559 |
| `ZetaGrowthNeg` | 531 |
| `ZetaLogDerivPole` | 109 |
| `ZetaLowerBound` | 217 |
| `ZetaStrip` | 130 |
| total (67) | 17256 |

## Mechanical changes (all 67 files, by script)

1. A line `module` and a blank line are inserted at the top of the file. In
   `FleetWeilCriterion.lean`, which starts with a licence comment, they are inserted after that
   comment.
2. Every `import X` becomes `public import X`.
3. A blank line and the line `@[expose] public section` are inserted after the last import.

Nothing else differs. Undoing these three edits gives back the 67 source files byte for byte; this
was checked for every file (`verification/README.md`, "Port check"). No declaration, statement,
proof, attribute, option, comment or docstring was edited, and no `private` modifier was added or
removed.

## Non-mechanical changes

None in the 67 ported files. The mechanical port compiled without further edits.

## Things a reader should know

- Docstrings and comments in the ported files are those of the source repository. Some refer to
  the source project by its working name `hp-proof`, to modules that are not in this repository, or
  to the source file not using the module system (header of `FleetWeilCriterion.lean`). They were
  left as they are so that the files stay identical to the source apart from the three edits above.
- `@[expose] public section` makes every declaration of a file public and exposes every definition
  body, including helpers that a hand-written port might keep private. This was chosen because it
  changes no declaration.
- Each source file sets `set_option autoImplicit false`; the source project also sets it in its
  Lake configuration, and `lakefile.toml` here does the same.
- The source project's `lakefile.lean` is replaced by a `lakefile.toml` that lists the modules of
  this repository; `lake-manifest.json` pins the same Mathlib revision and the same revisions of
  Mathlib's dependencies as the source repository.

## New files (not in the source repository)

`Challenge.lean`, `Solution.lean`, `Statements.lean`, `Verify.lean`, `comparator.json`,
`formalization.yaml`, `lakefile.toml`, `README.md`, `PORTING.md`, `NOTICE`, `verification/`.
`LICENSE` is the source repository's file, unchanged.
