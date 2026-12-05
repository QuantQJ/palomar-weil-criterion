# Verification record

| | |
|---|---|
| Lean | 4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), official release, arm64 macOS |
| Mathlib | `v4.35.0`, revision `56a005855ea17e0b0958f73ec801ae140b0a1679`; its dependencies as pinned in `lake-manifest.json` |
| Command | `lake build`, after deleting the project's build directory |
| Result | `Build completed successfully (9118 jobs)`, exit code 0, 2026-12-05 |

All 71 project modules (the 67 proof modules, `Challenge`, `Solution`, `Statements`, `Verify`) were
compiled from source in that run. Mathlib and its dependencies were taken from prebuilt object
files at the pinned revisions.

## Files

- `build.log`: full output of the command. The warnings are linter and deprecation messages from
  the proof modules and `declaration uses sorry` for `Challenge.lean`.
- `axioms.txt`: every `depends on axioms` line of `build.log`. The last four lines are printed by
  `Verify.lean`:
  `Verify.weil_positivity_criterion`, `Verify.solution_weil_positivity_criterion`,
  `RiemannHypothesis.weil_positivity_criterion` (the theorem of `Solution.lean`) and
  `FleetWeilCriterion.weil_positivity_criterion` each depend on `propext`, `Classical.choice`,
  `Quot.sound` only. The other lines are printed by three proof modules about their own lemmas.
- `grep.txt`: word search for `sorry`, `axiom`, `native_decide`, `admit` in all `.lean` files.
  Every hit is inside a comment or docstring except `Challenge.lean:77`, the placeholder proof of
  the Challenge theorem, which is required there.
- `port.py`: the script that produced the 67 ported files from the source repository.
- `port_check.py`, `port_check.txt`: **Port check.** Recomputes the import closure in the source
  repository at commit `4c72ebdd5a530f2b1439dd09662f430ac305eac0`, checks that this repository
  contains exactly those modules besides its own four, undoes the three mechanical edits and
  compares each file with its source byte for byte (no difference), checks the `module` header and
  the length of every `.lean` file, and repeats the keyword search with comments removed (one hit:
  the `sorry` of `Challenge.lean`).
- `PrintChallenge.lean`, `PrintSolution.lean`, `statement_Challenge.txt`, `statement_Solution.txt`:
  the three definitions, the type of the theorem and Mathlib's `RiemannHypothesis`, printed fully
  elaborated (`pp.all`) from `Challenge` and from `Solution` with
  `lake env lean verification/PrintChallenge.lean` and the same for `PrintSolution.lean`. The two
  outputs are identical byte for byte.

## Challenge text against upstream

`Challenge.lean` was generated from
`FormalConjectures/Paper/RiemannHypothesisEquivalents.lean` of google-deepmind/formal-conjectures
at commit `3c015386985e74819d9e30929dda3ed181f2d08e` (fetched 2026-12-05) by copying line ranges:
lines 1-15 (licence header), 33-34 (`open` lines), 36 (namespace), 148-160 (definitions),
162-171 (docstring), 173-177 (statement and `sorry`). Line 172, the attribute line
`@[category research solved, AMS 11 46]`, is omitted, and line 18 is replaced by
`public import Mathlib`. `Solution.lean` and `Statements.lean` were generated from the same line
ranges.

## Not done

- Comparator (`lake comparator`, or Palomar's workflow) was not run. On this machine it needs
  a Linux sandbox that is not available. The comparison of the two printouts above is a weaker
  substitute: it shows that the statement and the definitions elaborate to the same terms in both
  modules, and `Verify.lean` shows the axioms.
- No independent kernel (NanoDa and others) was run.
