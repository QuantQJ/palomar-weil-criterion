module

public import Statements
public import Solution
public import FleetWeilRH

/-!
# Verify

Proves the statement of `Statements.lean` from the proof modules, proves that the definitions of
`Statements.lean` agree with the copies used by the proof modules and by `Solution.lean`, and
prints the axioms.
-/

@[expose] public section

namespace Verify

/-! ## Bridges: `Statements` and the proof modules (`FleetWeilCriterion`) -/

theorem weilArchimedean_eq :
    Statements.weilArchimedean = FleetWeilCriterion.weilArchimedean := rfl

theorem weilNonArchimedean_eq :
    Statements.weilNonArchimedean = FleetWeilCriterion.weilNonArchimedean := rfl

theorem isTestFunction_eq :
    Statements.IsTestFunction = FleetWeilCriterion.IsTestFunction := rfl

theorem weilPositivityCriterion_iff :
    Statements.WeilPositivityCriterion ↔ FleetWeilCriterion.WeilPositivityCriterion := Iff.rfl

/-! ## Bridges: `Statements` and `Solution` (namespace `RiemannHypothesis`) -/

theorem solution_weilArchimedean_eq :
    Statements.weilArchimedean = RiemannHypothesis.weilArchimedean := rfl

theorem solution_weilNonArchimedean_eq :
    Statements.weilNonArchimedean = RiemannHypothesis.weilNonArchimedean := rfl

theorem solution_isTestFunction_eq :
    Statements.IsTestFunction = RiemannHypothesis.IsTestFunction := rfl

/-! ## The statement -/

theorem weil_positivity_criterion : Statements.WeilPositivityCriterion :=
  FleetWeilCriterion.weil_positivity_criterion

/-- The theorem of `Solution.lean` has the type recorded in `Statements.lean`. -/
theorem solution_weil_positivity_criterion : Statements.WeilPositivityCriterion :=
  RiemannHypothesis.weil_positivity_criterion

end Verify

#print axioms Verify.weil_positivity_criterion
#print axioms Verify.solution_weil_positivity_criterion
#print axioms RiemannHypothesis.weil_positivity_criterion
#print axioms FleetWeilCriterion.weil_positivity_criterion
