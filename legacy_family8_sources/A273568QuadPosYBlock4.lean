import A273568QuadPosYMasks
namespace Sun273568.Quad.Face8PosY
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
def cells28 : List Nat := [0x4000ce2b0000c75c0008001000200018eb00000]
theorem eq28 : m0 ||| accum 23 29 dirs23 dirs29 (0,1,3) (-1,2,1) (1,0,1) cells28 = m28 := by decide +kernel
theorem sparse28 : sparse 24 30 m28 PosYExceptions = true := by decide +kernel
#print axioms eq28
end Sun273568.Quad.Face8PosY
