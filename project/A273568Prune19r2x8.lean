import A273568Prune19Layers
namespace Sun273568.Prune19
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x8 : List Cut := []
theorem okr2x8 : validRow layer2 layer3 (4,0,4) r2x8 = true := by decide +kernel
end Sun273568.Prune19
