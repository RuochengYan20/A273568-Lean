import A273568QuadJoint
import A273568QuadPosZTree
namespace Sun273568.Quad
open Sun273568.Field
theorem includedPosZ : containsTable 24 30 PosZExceptions union8 = true := by decide +kernel
theorem certifiedPosZ : Certified 23 29 dirs23 dirs29 (0,1,3) (0,0,1) (1,1,0) union8 0 := enlarge includedPosZ Face8PosZ.complete
#print axioms certifiedPosZ
end Sun273568.Quad
