import A273568QuadInitial8

namespace Sun273568.Quad
open Geo Mark OddGrid Sun273568.Field Lines
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000

private def src8 : Label := ⟨(0,1,3), auxLines 29 (1,1,2) (1,3,0) (1,15,21) (1,27,16), (1,11,19), (1,4,12)⟩
private def dst8 : Label := ⟨(5,2,5), auxLines 29 (1,1,2) (0,1,2) (1,20,11) (1,16,27), (1,19,12), (1,11,4)⟩
private def tail8 : Bundle := [(23,(1,19,12)),(23,(1,11,4)),(5,(0,1,2)),(29,(1,16,27)),(29,(1,20,11))]

private theorem dstRejected8 : AllReject set8 dst8 := by
  apply eliminate shape8 (faces8 (5,2,5) (by decide +kernel))
  all_goals first | decide +kernel | (unfold Exceptional; decide +kernel)

theorem firstActualCut8 : AllReject set8 src8 := by
  apply rejectOfJump (q := 3) (K := tail8) (d := (1,1,2)) (b := (1,1,2)) (c := (0,0,2))
    (M := ((1,-2,2),(-2,-2,-1),(2,-1,-2))) (dst := dst8) _ _ dstRejected8
  · decide +kernel
  · intro a ha
    change a ∈ ([(23,(1,19,12)),(23,(1,11,4)),(3,(1,1,2)),(5,(0,1,2)),(29,(1,16,27)),(29,(1,20,11))] : Bundle) at ha
    simpa only [tail8, List.mem_cons, or_assoc, or_left_comm, or_comm] using ha

#print axioms firstActualCut8
end Sun273568.Quad
