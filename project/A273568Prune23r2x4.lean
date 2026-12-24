import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x4 : List Cut := [⟨15390,3,(1,0,3),[(5,(0,1,3)),(5,(1,2,0)),(23,(1,2,15)),(23,(1,8,21))],(1,1,1),(1,2,1),(1,0,0),((1,-2,-2),(2,-1,2),(-2,-2,1)),[17370,9090,0,810]⟩]
theorem okr2x4 : validRow layer2 layer3 (2,1,4) r2x4 = true := by decide +kernel
end Sun273568.Prune23
