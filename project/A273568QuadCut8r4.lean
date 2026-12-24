import A273568QuadMoves8
import A273568QuadLayers8

namespace Sun273568.Quad.Prune8
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

private def cuts_r4_x0 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x0 : validRepRound 24 30 moves L4 L5 0 cuts_r4_x0 = true := by decide +kernel

private def cuts_r4_x1 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x1 : validRepRound 24 30 moves L4 L5 1 cuts_r4_x1 = true := by decide +kernel

private def cuts_r4_x2 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x2 : validRepRound 24 30 moves L4 L5 2 cuts_r4_x2 = true := by decide +kernel

private def cuts_r4_x3 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x3 : validRepRound 24 30 moves L4 L5 3 cuts_r4_x3 = true := by decide +kernel

private def cuts_r4_x4 : List (List Nat) := [[],[],[807563],[],[],[723654],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[723654],[]]
theorem cut_r4_x4 : validRepRound 24 30 moves L4 L5 4 cuts_r4_x4 = true := by decide +kernel

private def cuts_r4_x5 : List (List Nat) := [[],[],[],[],[],[],[],[],[876576],[],[],[],[775859],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x5 : validRepRound 24 30 moves L4 L5 5 cuts_r4_x5 = true := by decide +kernel

private def cuts_r4_x6 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[235139],[],[],[],[],[],[370245],[]]
theorem cut_r4_x6 : validRepRound 24 30 moves L4 L5 6 cuts_r4_x6 = true := by decide +kernel

private def cuts_r4_x7 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x7 : validRepRound 24 30 moves L4 L5 7 cuts_r4_x7 = true := by decide +kernel

private def cuts_r4_x8 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x8 : validRepRound 24 30 moves L4 L5 8 cuts_r4_x8 = true := by decide +kernel

private def cuts_r4_x9 : List (List Nat) := [[],[],[],[],[],[],[920259],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x9 : validRepRound 24 30 moves L4 L5 9 cuts_r4_x9 = true := by decide +kernel

private def cuts_r4_x10 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[905674],[],[929289],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x10 : validRepRound 24 30 moves L4 L5 10 cuts_r4_x10 = true := by decide +kernel

private def cuts_r4_x11 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r4_x11 : validRepRound 24 30 moves L4 L5 11 cuts_r4_x11 = true := by decide +kernel

end Sun273568.Quad.Prune8
