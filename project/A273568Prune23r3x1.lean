import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r3x1 : List Cut := []
theorem okr3x1 : validRow layer3 layer4 (0,4,4) r3x1 = true := by decide +kernel
end Sun273568.Prune23
