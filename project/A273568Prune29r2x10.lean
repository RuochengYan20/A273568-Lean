import A273568Prune29Layers
namespace Sun273568.Prune29
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x10 : List Cut := []
theorem okr2x10 : validRow layer2 layer3 (5,2,5) r2x10 = true := by decide +kernel
end Sun273568.Prune29
