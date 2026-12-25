import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r3x4 : List Cut := [⟨10073,3,(1,2,4),[(5,(1,2,0)),(5,(1,0,2)),(23,(1,8,2)),(23,(1,20,17))],(1,1,2),(1,1,2),(2,0,0),((-1,2,-2),(2,-1,-2),(-2,-2,-1)),[22217,0,9797,5657]⟩]
theorem okr3x4 : validRow layer3 layer4 (2,1,4) r3x4 = true := by decide +kernel
end Sun273568.Prune23
