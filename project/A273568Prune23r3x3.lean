import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r3x3 : List Cut := []
theorem okr3x3 : validRow layer3 layer4 (1,2,4) r3x3 = true := by decide +kernel
end Sun273568.Prune23
