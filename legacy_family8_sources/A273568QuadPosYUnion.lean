import A273568QuadJoint
import A273568QuadPosYTree
namespace Sun273568.Quad
open Sun273568.Field
theorem includedPosY : containsTable 24 30 PosYExceptions union8 = true := by decide +kernel
theorem certifiedPosY : Certified 23 29 dirs23 dirs29 (0,1,3) (0,1,0) (1,0,1) union8 0 := enlarge includedPosY Face8PosY.complete
#print axioms certifiedPosY
end Sun273568.Quad
