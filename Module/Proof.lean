import Lean

namespace BoseEinsteinGeothermal

/-- All quantities use a common, discrete unit of energy per observation period. -/
structure System where
  geothermalInput : Nat
  externalInput : Nat
  condensateParticles : Nat
  excitationEnergy : Nat
  retainedHeat : Nat
  exportedHeat : Nat
  geothermalLimit : Nat

/-- Energy allocated to excitations above the condensate. -/
def excitationBudget (s : System) : Nat :=
  s.condensateParticles * s.excitationEnergy

/-- A closed accounting model for the observation period. -/
def EnergyBalanced (s : System) : Prop :=
  excitationBudget s + s.retainedHeat + s.exportedHeat =
    s.geothermalInput + s.externalInput

/-- The geothermal contribution is limited by the stated site-specific budget. -/
def GeothermalBounded (s : System) : Prop :=
  s.geothermalInput ≤ s.geothermalLimit

/-- A required heat allocation is a lower bound on heat retained and exported. -/
def HeatRequirement (s : System) (minimumHeat : Nat) : Prop :=
  minimumHeat ≤ s.retainedHeat + s.exportedHeat

/--
If energy is conserved and the geothermal input is bounded, then meeting a
minimum heat requirement leaves at most the remaining combined input for
condensate excitations. The second conclusion states the corresponding
feasibility condition for the required heat itself.
-/
theorem bose_einstein_geothermal_bound
    (s : System) (minimumHeat : Nat)
    (balance : EnergyBalanced s)
    (geothermal : GeothermalBounded s)
    (heat : HeatRequirement s minimumHeat) :
    excitationBudget s + minimumHeat ≤ s.geothermalLimit + s.externalInput ∧
      minimumHeat ≤ s.geothermalLimit + s.externalInput := by
  simp [EnergyBalanced] at balance
  simp [GeothermalBounded] at geothermal
  simp [HeatRequirement] at heat
  constructor <;> omega

end BoseEinsteinGeothermal
