import A273568Prune29Layers
namespace Sun273568.Prune29
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x7 : List Cut := []
theorem okr2x7 : validRow layer2 layer3 (3,3,5) r2x7 = true := by decide +kernel
end Sun273568.Prune29
