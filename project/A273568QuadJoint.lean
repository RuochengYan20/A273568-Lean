import A273568QuadUnion
import A273568QuadRest

namespace Sun273568.Quad
open Mark Sun273568.Field
set_option maxHeartbeats 160000000
set_option maxRecDepth 64000

theorem included8 : containsTable 24 30 sampleExceptions union8 = true := by
  decide +kernel

theorem first8 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,0,0) (0,1,1) union8 0 :=
  enlarge included8 Face8.complete

def Outstanding8 : Prop :=
  OtherFive union8 ∧ Residual set8 29 dirs23 dirs29 (0,1,3) union8 ∧
  ∀ x ∈ book0.reps, x ≠ (0,1,3) → ∃ B,
    Six 23 29 dirs23 dirs29 x B ∧ Residual set8 29 dirs23 dirs29 x B

theorem assemble8 (h : Outstanding8) : DataFor set8 23 29 dirs23 dirs29 :=
  restore ⟨⟨union8,included8,h.1,h.2.1⟩,h.2.2⟩

theorem conditional_union
    (h1 : DataFor set1 17 19 dirs17 dirs19)
    (h2 : DataFor set2 17 23 dirs17 dirs23)
    (h3 : DataFor set3 17 29 dirs17 dirs29)
    (h5 : DataFor set5 19 23 dirs19 dirs23)
    (h6 : DataFor set6 19 29 dirs19 dirs29)
    (h8 : Outstanding8) :
    ∀ n : ℕ, ∃ w x y z : ℤ, w^2+x^2+y^2+z^2 = (n : ℤ) ∧
      0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ ∃ m : ℕ, w+x+2*y-4*z = 2*(m : ℤ)^3 :=
  conditional h1 h2 h3 h5 h6 (assemble8 h8)

#print axioms included8
#print axioms first8
#print axioms conditional_union
#check conditional_union
end Sun273568.Quad

