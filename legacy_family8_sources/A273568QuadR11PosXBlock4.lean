import A273568QuadR11PosXMasks
namespace Sun273568.Quad.Face8R11PosX
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
def cells28 : List Nat := [0x18eb80010002000671580010002000671500000]
theorem eq28 : m0 ||| accum 23 29 dirs23 dirs29 (5,3,3) (2,-1,1) (0,1,1) cells28 = m28 := by decide +kernel
theorem sparse28 : sparse 24 30 m28 R11PosXExceptions = true := by decide +kernel
#print axioms eq28
end Sun273568.Quad.Face8R11PosX
