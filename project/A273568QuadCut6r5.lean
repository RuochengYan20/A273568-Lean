import A273568QuadMoves6
import A273568QuadLayers6

namespace Sun273568.Quad.Prune6
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

private def cuts_r5_x0 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x0 : validRepRound 20 30 moves L5 L6 0 cuts_r5_x0 = true := by decide +kernel

private def cuts_r5_x1 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x1 : validRepRound 20 30 moves L5 L6 1 cuts_r5_x1 = true := by decide +kernel

private def cuts_r5_x2 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x2 : validRepRound 20 30 moves L5 L6 2 cuts_r5_x2 = true := by decide +kernel

private def cuts_r5_x3 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x3 : validRepRound 20 30 moves L5 L6 3 cuts_r5_x3 = true := by decide +kernel

private def cuts_r5_x4 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x4 : validRepRound 20 30 moves L5 L6 4 cuts_r5_x4 = true := by decide +kernel

private def cuts_r5_x5 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x5 : validRepRound 20 30 moves L5 L6 5 cuts_r5_x5 = true := by decide +kernel

private def cuts_r5_x6 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x6 : validRepRound 20 30 moves L5 L6 6 cuts_r5_x6 = true := by decide +kernel

private def cuts_r5_x7 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x7 : validRepRound 20 30 moves L5 L6 7 cuts_r5_x7 = true := by decide +kernel

private def cuts_r5_x8 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x8 : validRepRound 20 30 moves L5 L6 8 cuts_r5_x8 = true := by decide +kernel

private def cuts_r5_x9 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[501226,501295,506338],[],[]]
theorem cut_r5_x9 : validRepRound 20 30 moves L5 L6 9 cuts_r5_x9 = true := by decide +kernel

private def cuts_r5_x10 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x10 : validRepRound 20 30 moves L5 L6 10 cuts_r5_x10 = true := by decide +kernel

private def cuts_r5_x11 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r5_x11 : validRepRound 20 30 moves L5 L6 11 cuts_r5_x11 = true := by decide +kernel

end Sun273568.Quad.Prune6
