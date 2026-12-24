import A273568QuadJoint
import A273568QuadNegTree

namespace Sun273568.Quad
open Sun273568.Field

theorem negXIncluded8 : containsTable 24 30 negXExceptions union8 = true := by
  decide +kernel

theorem negX8 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,0,0) (0,1,1) union8 0 :=
  enlarge negXIncluded8 Face8NegX.complete

#print axioms negX8
end Sun273568.Quad
