import A273568Prune23Layers
namespace Sun273568.Prune23
set_option maxHeartbeats 180000000
set_option maxRecDepth 56000
def r2x2 : List Cut := []
theorem okr2x2 : validRow layer2 layer3 (1,0,3) r2x2 = true := by decide +kernel
end Sun273568.Prune23
