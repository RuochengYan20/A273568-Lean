import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r3x6 : List Cut := []
theorem okr3x6 : validRow layer3 layer4 (3,0,1) r3x6 = true := by decide +kernel
end Sun273568.Prune23
