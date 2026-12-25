import A273568Prune19Layers
namespace Sun273568.Prune19
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x3 : List Cut := [⟨11374,3,(0,1,3),[(5,(0,1,2)),(5,(0,1,3)),(19,(1,18,6)),(19,(1,3,3))],(1,1,1),(1,2,2),(2,0,0),((-1,2,2),(-2,1,-2),(-2,-2,1)),[8627,2927,77,0]⟩]
theorem okr2x3 : validRow layer2 layer3 (1,2,4) r2x3 = true := by decide +kernel
end Sun273568.Prune19
