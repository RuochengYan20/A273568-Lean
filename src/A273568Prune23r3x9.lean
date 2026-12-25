import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r3x9 : List Cut := []
theorem okr3x9 : validRow layer3 layer4 (4,1,2) r3x9 = true := by decide +kernel
end Sun273568.Prune23
