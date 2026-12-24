import A273568QuadJoint
import A273568QuadNegZTree
namespace Sun273568.Quad
open Sun273568.Field
theorem includedNegZ : containsTable 24 30 NegZExceptions union8 = true := by decide +kernel
theorem certifiedNegZ : Certified 23 29 dirs23 dirs29 (0,1,3) (0,0,-1) (1,1,0) union8 0 := enlarge includedNegZ Face8NegZ.complete
#print axioms certifiedNegZ
end Sun273568.Quad
