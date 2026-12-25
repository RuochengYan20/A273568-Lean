import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x7 : List Cut := [⟨17605,3,(4,1,2),[(5,(1,3,0)),(5,(1,0,3)),(23,(1,8,2)),(23,(1,21,15))],(1,2,1),(1,2,1),(2,0,0),((-1,-2,2),(-2,-1,-2),(2,-2,-1)),[20615,12335,0,4055]⟩]
theorem okr2x7 : validRow layer2 layer3 (3,3,5) r2x7 = true := by decide +kernel
end Sun273568.Prune23
