import A273568Prune29Layers
namespace Sun273568.Prune29
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x3 : List Cut := []
theorem okr2x3 : validRow layer2 layer3 (1,2,4) r2x3 = true := by decide +kernel
end Sun273568.Prune29
