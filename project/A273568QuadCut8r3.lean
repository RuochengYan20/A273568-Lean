import A273568QuadMoves8
import A273568QuadLayers8

namespace Sun273568.Quad.Prune8
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

private def cuts_r3_x0 : List (List Nat) := [[],[959147,975499,975540],[886254],[],[],[],[1782147],[886350,886254],[658093,657836],[1887716],[],[],[],[657836],[974440,974450,958024],[],[],[839140],[733571],[],[],[],[],[]]
theorem cut_r3_x0 : validRepRound 24 30 moves L3 L4 0 cuts_r3_x0 = true := by decide +kernel

private def cuts_r3_x1 : List (List Nat) := [[],[],[],[437863,437939],[],[],[],[534081,533536],[498342,497894],[],[],[],[594560,594578],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x1 : validRepRound 24 30 moves L3 L4 1 cuts_r3_x1 = true := by decide +kernel

private def cuts_r3_x2 : List (List Nat) := [[],[885825],[],[656832,4730403],[],[],[],[],[],[466530,539362,3685107],[],[534114,3684546,539238],[],[853547,4658752],[],[689776],[],[],[],[],[],[],[],[]]
theorem cut_r3_x2 : validRepRound 24 30 moves L3 L4 2 cuts_r3_x2 = true := by decide +kernel

private def cuts_r3_x3 : List (List Nat) := [[],[],[],[],[],[2892069],[],[],[563910],[],[741797,366094],[],[],[1612486],[950920],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x3 : validRepRound 24 30 moves L3 L4 3 cuts_r3_x3 = true := by decide +kernel

private def cuts_r3_x4 : List (List Nat) := [[],[],[6050251],[962123,762594,3025504],[],[],[1772230],[],[],[],[],[],[],[3609128],[],[],[],[],[],[],[762594],[],[529800],[]]
theorem cut_r3_x4 : validRepRound 24 30 moves L3 L4 4 cuts_r3_x4 = true := by decide +kernel

private def cuts_r3_x5 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[723666],[],[962209],[],[],[658660],[927328],[],[],[],[],[],[],[],[]]
theorem cut_r3_x5 : validRepRound 24 30 moves L3 L4 5 cuts_r3_x5 = true := by decide +kernel

private def cuts_r3_x6 : List (List Nat) := [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
theorem cut_r3_x6 : validRepRound 24 30 moves L3 L4 6 cuts_r3_x6 = true := by decide +kernel

private def cuts_r3_x7 : List (List Nat) := [[823392],[],[969322],[857350,857542],[],[],[],[],[736770],[1750340,767370],[736770],[],[],[2920544],[],[398693],[],[],[],[],[],[],[4931074],[]]
theorem cut_r3_x7 : validRepRound 24 30 moves L3 L4 7 cuts_r3_x7 = true := by decide +kernel

private def cuts_r3_x8 : List (List Nat) := [[],[],[3067237],[],[636164],[],[636589],[],[],[],[],[],[4077198],[],[],[],[3845638],[],[],[],[],[],[2987745],[]]
theorem cut_r3_x8 : validRepRound 24 30 moves L3 L4 8 cuts_r3_x8 = true := by decide +kernel

private def cuts_r3_x9 : List (List Nat) := [[],[],[],[235974,1284288],[2393442],[296290,2761125,840101],[],[131588,463364,855564,663049],[],[],[],[],[],[],[],[],[],[296290],[],[592611],[],[],[],[]]
theorem cut_r3_x9 : validRepRound 24 30 moves L3 L4 9 cuts_r3_x9 = true := by decide +kernel

private def cuts_r3_x10 : List (List Nat) := [[],[],[],[3002826],[],[],[2005545],[],[],[],[],[],[669059],[],[],[],[],[929289,5169312,863428],[],[],[2495123],[698034],[655751,724618,956969],[1704160]]
theorem cut_r3_x10 : validRepRound 24 30 moves L3 L4 10 cuts_r3_x10 = true := by decide +kernel

private def cuts_r3_x11 : List (List Nat) := [[],[2018037],[],[4115189],[],[],[1981504],[4078656],[],[],[3778884,3778885],[],[],[2661902,2662094],[],[],[],[4115189,927970],[],[],[],[],[4078656,958194],[]]
theorem cut_r3_x11 : validRepRound 24 30 moves L3 L4 11 cuts_r3_x11 = true := by decide +kernel

end Sun273568.Quad.Prune8
