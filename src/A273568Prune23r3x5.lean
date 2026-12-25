import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r3x5 : List Cut := []
theorem okr3x5 : validRow layer3 layer4 (2,5,5) r3x5 = true := by decide +kernel
end Sun273568.Prune23
