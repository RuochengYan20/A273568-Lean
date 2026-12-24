import A273568Criterion
import A273568Heads15
import A273568Heads16
import A273568Heads17
import A273568Heads18
import A273568Heads19
import A273568Heads20
import A273568Heads21
namespace Sun273568.Batch

def bands21 : List Nat := [
  (move mask15y0 ||| move mask15y1 ||| move mask15y2 ||| move mask15y3 ||| move mask15y4 ||| move mask15y5 ||| move mask15y6 ||| move mask15y7 ||| move mask15y8 ||| move mask15y9 ||| move mask15y10 ||| move mask15y11 ||| move mask15y12 ||| move mask15y13 ||| move mask15y14 ||| move mask15y15 ||| move mask15y16 ||| move mask15y17 ||| move mask15y18 ||| move mask15y19 ||| move mask15y20 ||| move mask15y21 ||| move mask15y22 ||| move mask15y23 ||| move mask15y24 ||| move mask15y25),
  (move mask16y0 ||| move mask16y1),
  (move mask17y0 ||| move mask17y1),
  (move mask18y0),
  (move mask19y0 ||| move mask19y1 ||| move mask19y2),
  (move mask20y0),
  (move mask21y0 ||| move mask21y1 ||| move mask21y2 ||| move mask21y3)]

set_option maxHeartbeats 9000000 in
set_option maxRecDepth 12000 in
theorem pass21 : passes 14 bands21 = true := by decide +kernel

end Sun273568.Batch
#print axioms Sun273568.Batch.pass21
