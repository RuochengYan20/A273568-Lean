import A273568QuadJoint
import A273568QuadNegYTree
namespace Sun273568.Quad
open Sun273568.Field
theorem includedNegY : containsTable 24 30 NegYExceptions union8 = true := by decide +kernel
theorem certifiedNegY : Certified 23 29 dirs23 dirs29 (0,1,3) (0,-1,0) (1,0,1) union8 0 := enlarge includedNegY Face8NegY.complete
#print axioms certifiedNegY
end Sun273568.Quad
