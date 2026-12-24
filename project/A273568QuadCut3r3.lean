import A273568QuadMoves3
import A273568QuadLayers3

namespace Sun273568.Quad.Prune3
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

private def cuts_r3_x0 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x0 : validRepRound 18 30 moves L3 L4 0 cuts_r3_x0 = true := by decide +kernel

private def cuts_r3_x1 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x1 : validRepRound 18 30 moves L3 L4 1 cuts_r3_x1 = true := by decide +kernel

private def cuts_r3_x2 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[762119],[],[],[],[],[],[825797]]
theorem cut_r3_x2 : validRepRound 18 30 moves L3 L4 2 cuts_r3_x2 = true := by decide +kernel

private def cuts_r3_x3 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[363841],[],[],[],[],[]]
theorem cut_r3_x3 : validRepRound 18 30 moves L3 L4 3 cuts_r3_x3 = true := by decide +kernel

private def cuts_r3_x4 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[5088680],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x4 : validRepRound 18 30 moves L3 L4 4 cuts_r3_x4 = true := by decide +kernel

private def cuts_r3_x5 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x5 : validRepRound 18 30 moves L3 L4 5 cuts_r3_x5 = true := by decide +kernel

private def cuts_r3_x6 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x6 : validRepRound 18 30 moves L3 L4 6 cuts_r3_x6 = true := by decide +kernel

private def cuts_r3_x7 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[303393,1352138,2564391,2827720],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x7 : validRepRound 18 30 moves L3 L4 7 cuts_r3_x7 = true := by decide +kernel

private def cuts_r3_x8 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x8 : validRepRound 18 30 moves L3 L4 8 cuts_r3_x8 = true := by decide +kernel

private def cuts_r3_x9 : List (List Nat) := [[],[],[],[1284291],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[4889923],[],[]]
theorem cut_r3_x9 : validRepRound 18 30 moves L3 L4 9 cuts_r3_x9 = true := by decide +kernel

private def cuts_r3_x10 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[937511],[2400514,3581474,2990433],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x10 : validRepRound 18 30 moves L3 L4 10 cuts_r3_x10 = true := by decide +kernel

private def cuts_r3_x11 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x11 : validRepRound 18 30 moves L3 L4 11 cuts_r3_x11 = true := by decide +kernel

end Sun273568.Quad.Prune3
