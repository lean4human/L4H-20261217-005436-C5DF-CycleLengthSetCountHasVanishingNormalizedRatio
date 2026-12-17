import Mathlib

/-- The set of lengths of simple cycles occurring in the graph. -/
def erdos84CycleSet (n : ℕ) (G : SimpleGraph (Fin n)) : Set ℕ :=
  {length | ∃ (v : Fin n) (p : G.Walk v v), p.IsCycle ∧ p.length = length}

/-- The number of distinct cycle-length sets realized on exactly n vertices. -/
noncomputable def erdos84CycleSetCount (n : ℕ) : ℕ :=
  Set.ncard (Set.range (erdos84CycleSet n))

def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun n : ℕ => (erdos84CycleSetCount n : ℝ) / (2 : ℝ) ^ n)
    Filter.atTop (nhds (0 : ℝ))
