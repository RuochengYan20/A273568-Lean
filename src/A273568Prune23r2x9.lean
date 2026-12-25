import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x9 : List Cut := []
theorem okr2x9 : validRow layer2 layer3 (4,1,2) r2x9 = true := by decide +kernel
end Sun273568.Prune23
