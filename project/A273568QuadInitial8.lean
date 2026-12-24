import A273568QuadFacesFamily8

namespace Sun273568.Quad
open Geo Mark OddGrid Sun273568.Field

/-- Keep labels outside the certified representatives conservatively. -/
def liveInitial8 (a : Label) : Prop :=
  ¬ (a.x ∈ book0.reps ∧ GeometricCut 29 dirs23 dirs29 exception8 a)

theorem safeInitial8 : SafeLayer set8 liveInitial8 := by
  classical
  intro a ha
  obtain ⟨hx, u, hu, v, hv, d, f, hdf, e, g, heg, eq, ok⟩ :=
    not_not.mp (show ¬ ¬ (a.x ∈ book0.reps ∧ GeometricCut 29 dirs23 dirs29 exception8 a) from ha)
  exact eq ▸ eliminate shape8 (faces8 a.x hx) hu hv hdf heg ok

#print axioms safeInitial8
end Sun273568.Quad
