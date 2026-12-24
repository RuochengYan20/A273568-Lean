import A273568QuadPrune

namespace Sun273568.Quad
open Geo Mark OddGrid Sun273568.Field Lines

/-- Every certificate in a batch can use exclusions from the old layer. -/
theorem removeBatch {F : Family} {old : Label → Prop} {cuts : List Label}
    (safe : SafeLayer F old)
    (checked : ∀ a ∈ cuts, AllReject F a) :
    SafeLayer F (fun a => old a ∧ a ∉ cuts) := by
  classical
  apply advanceLayer safe
  intro a ho hn
  exact checked a (by by_contra hc; exact hn ⟨ho, hc⟩)

theorem rejectOfOldJump {F : Family} {old : Label → Prop}
    {src dst : Label} {q : ℤ} {d b c : Vec} {M : Mat} {K : Bundle}
    (safe : SafeLayer F old) (absent : ¬ old dst)
    (move : jump (modulus F) q src.x dst.x (bundle F src) K d b c M = true)
    (sub : ∀ a ∈ bundle F dst, a ∈ (q,b) :: K) : AllReject F src :=
  rejectOfJump move sub (safe dst absent)

#print axioms removeBatch
#print axioms rejectOfOldJump
end Sun273568.Quad
