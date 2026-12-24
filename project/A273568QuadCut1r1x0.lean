import A273568QuadMoves1
import A273568QuadLayers1

namespace Sun273568.Quad.Prune1
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

private def cuts_t0 : List Nat := []
private def cuts_t1 : List Nat := [2696387,2662432,2400486,3548387,399907,268483,3449027,598211,3476706,2400482,336098,2434274,2427106,2662496,2595366,504359,504035,2598118,1348070,504355,2663521,2629728,403683,2687201,496164,5837348,3751460,607780,2687271,1647906,3742944,4788516,4489511,2598249,501289,1648169,2329057,1617348]
private def cuts_t2 : List Nat := [2660547,570926,234627,604225,5844099,597057,229473,4423976,496771,491782,131366,3380740,3539238,3579176,506052,2556166,599525,1644774]
private def cuts_t3 : List Nat := [362625,297249,2602246,2629729,303553,567847]
private def cuts_t4 : List Nat := [3778982,66086,65926,66092,568813,568737,2463169,3708353,568769,3708356,532974]
private def cuts_t5 : List Nat := [1212833,5676517,302500,232868]
private def cuts_t6 : List Nat := [166438,1679585,3408097,567809]
private def cuts_t7 : List Nat := [2665965,567790,600525]
private def cuts_t8 : List Nat := [599336,566601,2695496]
private def cuts_t9 : List Nat := [166437,599554,3513474,1584258]
private def cuts_t10 : List Nat := [1280322,328007,5701894,131399]
private def cuts_t11 : List Nat := [3679557,235045,234853,235051,598338,598344,2361634,3737890,598306,3737895,634152]
private def cuts_t12 : List Nat := [267490,333250,2568677,599588,370978,2731072]
private def cuts_t13 : List Nat := [604713,2688160,229440,557121,65760,5808352,570433,395488,400869,5472750,2556398,3644869,3211783,232901,438501,2530789,567558,1606820]
private def cuts_t14 : List Nat := [2664608,3746914,3516580,3647616,493088,361632,3516576,568480,2661828,404014,1616430,396839,5803559,3715623,4529604,2501068,4754887,2661506,3702915,1616321,607783,3746912,500864,3779680,3745856,2500772,504356,2491941,503936,1379589,504352,3444865,2397313,2467969,2434177,369793,2261250,1646887]
private def cuts_t15 : List Nat := []
private def cuts_t16 : List Nat := [525761]
private def cuts_t17 : List Nat := [235681,197989,460326,198187]
private def cuts_t18 : List Nat := [432677,198188,32962,198022]
private def cuts_t19 : List Nat := [629026]
private def cuts_t20 : List Nat := [604707,466115,269603,1516067,269507,3778982,4686240,633026,633250,1376453,2425253,622784,1419426,1349030,1587296,4658468,2568640,1587648,2564553,537035,3613166,2695650,2568353,464228,3609961,229573,2327941,604355,604710,4660611,4660614,604550,5871974,2331845,202022,2725216,630114,3347814,2725222,202089,335010]
private def cuts_t21 : List Nat := [2663621,2658464,2130472,1409088,2458018,2465056,5474368,2327713,499141,2528613,638368]
private def cuts_t22 : List Nat := [2333231,1317985,2366785,3745989,2690243,4358241,2359747,2293954,393510,536899,2558342]
private def cuts_t23 : List Nat := [3679557,4595011,533665,533825,1350853,2399558,531619,1351873,570912,426144,360896,1486368,360608,1378629,2602275,638345,428423,4622791,2525644,2534696,1684576,1684771,3583433,2602178,2665729,295105,2162885,229573,5768581,524673,2623875,3212677,2623877,67013,67020,2294118,4620645,570528,4620640,570725,570917]

private theorem ok_t0 : validCell 18 20 moves L1 L2 0 0 cuts_t0 = true := by decide +kernel
private theorem ok_t1 : validCell 18 20 moves L1 L2 0 1 cuts_t1 = true := by decide +kernel
private theorem ok_t2 : validCell 18 20 moves L1 L2 0 2 cuts_t2 = true := by decide +kernel
private theorem ok_t3 : validCell 18 20 moves L1 L2 0 3 cuts_t3 = true := by decide +kernel
private theorem ok_t4 : validCell 18 20 moves L1 L2 0 4 cuts_t4 = true := by decide +kernel
private theorem ok_t5 : validCell 18 20 moves L1 L2 0 5 cuts_t5 = true := by decide +kernel
private theorem ok_t6 : validCell 18 20 moves L1 L2 0 6 cuts_t6 = true := by decide +kernel
private theorem ok_t7 : validCell 18 20 moves L1 L2 0 7 cuts_t7 = true := by decide +kernel
private theorem ok_t8 : validCell 18 20 moves L1 L2 0 8 cuts_t8 = true := by decide +kernel
private theorem ok_t9 : validCell 18 20 moves L1 L2 0 9 cuts_t9 = true := by decide +kernel
private theorem ok_t10 : validCell 18 20 moves L1 L2 0 10 cuts_t10 = true := by decide +kernel
private theorem ok_t11 : validCell 18 20 moves L1 L2 0 11 cuts_t11 = true := by decide +kernel
private theorem ok_t12 : validCell 18 20 moves L1 L2 0 12 cuts_t12 = true := by decide +kernel
private theorem ok_t13 : validCell 18 20 moves L1 L2 0 13 cuts_t13 = true := by decide +kernel
private theorem ok_t14 : validCell 18 20 moves L1 L2 0 14 cuts_t14 = true := by decide +kernel
private theorem ok_t15 : validCell 18 20 moves L1 L2 0 15 cuts_t15 = true := by decide +kernel
private theorem ok_t16 : validCell 18 20 moves L1 L2 0 16 cuts_t16 = true := by decide +kernel
private theorem ok_t17 : validCell 18 20 moves L1 L2 0 17 cuts_t17 = true := by decide +kernel
private theorem ok_t18 : validCell 18 20 moves L1 L2 0 18 cuts_t18 = true := by decide +kernel
private theorem ok_t19 : validCell 18 20 moves L1 L2 0 19 cuts_t19 = true := by decide +kernel
private theorem ok_t20 : validCell 18 20 moves L1 L2 0 20 cuts_t20 = true := by decide +kernel
private theorem ok_t21 : validCell 18 20 moves L1 L2 0 21 cuts_t21 = true := by decide +kernel
private theorem ok_t22 : validCell 18 20 moves L1 L2 0 22 cuts_t22 = true := by decide +kernel
private theorem ok_t23 : validCell 18 20 moves L1 L2 0 23 cuts_t23 = true := by decide +kernel

private def cuts_r1_x0 : List (List Nat) := [cuts_t0,cuts_t1,cuts_t2,cuts_t3,cuts_t4,cuts_t5,cuts_t6,cuts_t7,cuts_t8,cuts_t9,cuts_t10,cuts_t11,cuts_t12,cuts_t13,cuts_t14,cuts_t15,cuts_t16,cuts_t17,cuts_t18,cuts_t19,cuts_t20,cuts_t21,cuts_t22,cuts_t23]

theorem cut_r1_x0 : validRepRound 18 20 moves L1 L2 0 cuts_r1_x0 = true := by
  unfold validRepRound
  rw [List.all_eq_true]
  intro t ht
  rw [List.mem_range] at ht
  have h24 : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨ t = 7 ∨ t = 8 ∨ t = 9 ∨ t = 10 ∨ t = 11 ∨ t = 12 ∨ t = 13 ∨ t = 14 ∨ t = 15 ∨ t = 16 ∨ t = 17 ∨ t = 18 ∨ t = 19 ∨ t = 20 ∨ t = 21 ∨ t = 22 ∨ t = 23 := by omega
  rcases h24 with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ok_t0
  · exact ok_t1
  · exact ok_t2
  · exact ok_t3
  · exact ok_t4
  · exact ok_t5
  · exact ok_t6
  · exact ok_t7
  · exact ok_t8
  · exact ok_t9
  · exact ok_t10
  · exact ok_t11
  · exact ok_t12
  · exact ok_t13
  · exact ok_t14
  · exact ok_t15
  · exact ok_t16
  · exact ok_t17
  · exact ok_t18
  · exact ok_t19
  · exact ok_t20
  · exact ok_t21
  · exact ok_t22
  · exact ok_t23

end Sun273568.Quad.Prune1
