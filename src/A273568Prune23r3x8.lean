import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r3x8 : List Cut := []
theorem okr3x8 : validRow layer3 layer4 (4,0,4) r3x8 = true := by decide +kernel
end Sun273568.Prune23
