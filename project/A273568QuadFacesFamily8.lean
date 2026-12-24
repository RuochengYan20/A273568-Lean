import A273568QuadPrune
import A273568QuadSixFaces8
import A273568QuadSixR01
import A273568QuadSixR02
import A273568QuadSixR03
import A273568QuadSixR04
import A273568QuadSixR05
import A273568QuadSixR06
import A273568QuadSixR07
import A273568QuadSixR08
import A273568QuadSixR09
import A273568QuadSixR10
import A273568QuadSixR11

namespace Sun273568.Quad
open Geo Mark OddGrid Sun273568.Field

def exception8 (x : Vec) : Exceptions :=
  if x = (0,1,3) then union8 else
  if x = (0,4,4) then unionR01 else
  if x = (1,0,3) then unionR02 else
  if x = (1,2,4) then unionR03 else
  if x = (2,1,4) then unionR04 else
  if x = (2,5,5) then unionR05 else
  if x = (3,0,1) then unionR06 else
  if x = (3,3,5) then unionR07 else
  if x = (4,0,4) then unionR08 else
  if x = (4,1,2) then unionR09 else
  if x = (5,2,5) then unionR10 else
  if x = (5,3,3) then unionR11 else
  []

private theorem sixR00 : Six 23 29 dirs23 dirs29 (0,1,3) union8 :=
  ⟨first8, otherFive8⟩

theorem faces8 (x : Vec) (hx : x ∈ book0.reps) : Six 23 29 dirs23 dirs29 x (exception8 x) := by
  change x ∈ [(0,1,3),(0,4,4),(1,0,3),(1,2,4),(2,1,4),(2,5,5),(3,0,1),(3,3,5),(4,0,4),(4,1,2),(5,2,5),(5,3,3)] at hx
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · simpa [exception8] using sixR00
  · simpa [exception8] using sixR01
  · simpa [exception8] using sixR02
  · simpa [exception8] using sixR03
  · simpa [exception8] using sixR04
  · simpa [exception8] using sixR05
  · simpa [exception8] using sixR06
  · simpa [exception8] using sixR07
  · simpa [exception8] using sixR08
  · simpa [exception8] using sixR09
  · simpa [exception8] using sixR10
  · simpa [exception8] using sixR11

#print axioms faces8
end Sun273568.Quad
