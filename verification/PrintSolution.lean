module

import Solution

/-! Prints, fully elaborated, the three definitions and the type of the theorem of `Solution.lean`.
Run: `lake env lean verification/PrintSolution.lean`. The two printouts are compared in
`verification/README.md`. -/

set_option pp.all true
#print RiemannHypothesis.weilArchimedean
#print RiemannHypothesis.weilNonArchimedean
#print RiemannHypothesis.IsTestFunction
#check @RiemannHypothesis.weil_positivity_criterion
#print RiemannHypothesis
