import Module.Proof

open BoseEinsteinGeothermal

/-- The heat requirement and excitation allocation jointly fit within the
geothermal limit plus external input. -/
theorem challenge
    (s : System) (minimumHeat : Nat)
    (balance : EnergyBalanced s)
    (geothermal : GeothermalBounded s)
    (heat : HeatRequirement s minimumHeat) :
    s.condensateParticles * s.excitationEnergy + minimumHeat ≤
      s.geothermalLimit + s.externalInput ∧
    minimumHeat ≤ s.geothermalLimit + s.externalInput := by
  simpa [excitationBudget] using
    bose_einstein_geothermal_bound s minimumHeat balance geothermal heat

#print axioms challenge
