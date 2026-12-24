import A273568QuadMoves2
import A273568QuadLayers2

namespace Sun273568.Quad.Prune2
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

private def cuts_r3_x0 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x0 : validRepRound 18 24 moves L3 L4 0 cuts_r3_x0 = true := by decide +kernel

private def cuts_r3_x1 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x1 : validRepRound 18 24 moves L3 L4 1 cuts_r3_x1 = true := by decide +kernel

private def cuts_r3_x2 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[233891],[],[742752],[],[]]
theorem cut_r3_x2 : validRepRound 18 24 moves L3 L4 2 cuts_r3_x2 = true := by decide +kernel

private def cuts_r3_x3 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[702921],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x3 : validRepRound 18 24 moves L3 L4 3 cuts_r3_x3 = true := by decide +kernel

private def cuts_r3_x4 : List (List Nat) := [[],[436550],[],[535077],[],[],[],[],[],[],[],[3876389,2834981],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x4 : validRepRound 18 24 moves L3 L4 4 cuts_r3_x4 = true := by decide +kernel

private def cuts_r3_x5 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x5 : validRepRound 18 24 moves L3 L4 5 cuts_r3_x5 = true := by decide +kernel

private def cuts_r3_x6 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x6 : validRepRound 18 24 moves L3 L4 6 cuts_r3_x6 = true := by decide +kernel

private def cuts_r3_x7 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x7 : validRepRound 18 24 moves L3 L4 7 cuts_r3_x7 = true := by decide +kernel

private def cuts_r3_x8 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x8 : validRepRound 18 24 moves L3 L4 8 cuts_r3_x8 = true := by decide +kernel

private def cuts_r3_x9 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[2327968,2557344],[],[]]
theorem cut_r3_x9 : validRepRound 18 24 moves L3 L4 9 cuts_r3_x9 = true := by decide +kernel

private def cuts_r3_x10 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x10 : validRepRound 18 24 moves L3 L4 10 cuts_r3_x10 = true := by decide +kernel

private def cuts_r3_x11 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x11 : validRepRound 18 24 moves L3 L4 11 cuts_r3_x11 = true := by decide +kernel

end Sun273568.Quad.Prune2
