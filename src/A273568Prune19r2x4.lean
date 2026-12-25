import A273568Prune19Layers
namespace Sun273568.Prune19
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x4 : List Cut := []
theorem okr2x4 : validRow layer2 layer3 (2,1,4) r2x4 = true := by decide +kernel
end Sun273568.Prune19
