import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x1 : List Cut := []
theorem okr2x1 : validRow layer2 layer3 (0,4,4) r2x1 = true := by decide +kernel
end Sun273568.Prune23
