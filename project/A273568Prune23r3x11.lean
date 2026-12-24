import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r3x11 : List Cut := []
theorem okr3x11 : validRow layer3 layer4 (5,3,3) r3x11 = true := by decide +kernel
end Sun273568.Prune23
