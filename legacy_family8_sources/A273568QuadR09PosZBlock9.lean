import A273568QuadR09PosZMasks
namespace Sun273568.Quad.Face8R09PosZ
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
def cells54 : List Nat := [0x67158001000200067158001000200018eb00000]
theorem eq54 : m43 ||| accum 23 29 dirs23 dirs29 (4,1,2) (-3,3,4) (1,1,0) cells54 = m54 := by decide +kernel
theorem sparse54 : sparse 24 30 m54 R09PosZExceptions = true := by decide +kernel
def cells55 : List Nat := [0x67158001000200067158001000200018eb00000]
theorem eq55 : m43 ||| accum 23 29 dirs23 dirs29 (4,1,2) (-3,1,4) (1,1,0) cells55 = m55 := by decide +kernel
theorem sparse55 : sparse 24 30 m55 R09PosZExceptions = true := by decide +kernel
def cells56 : List Nat := [0x67158001000200067158001000200018eb00000]
theorem eq56 : m0 ||| accum 23 29 dirs23 dirs29 (4,1,2) (-1,-1,2) (1,1,0) cells56 = m56 := by decide +kernel
theorem sparse56 : sparse 24 30 m56 R09PosZExceptions = true := by decide +kernel
#print axioms eq54
end Sun273568.Quad.Face8R09PosZ
