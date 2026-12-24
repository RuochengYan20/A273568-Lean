import A273568Prune23Proof
import A273568Tripleq23x0
import A273568Tripleq23x1
import A273568Tripleq23x2
import A273568Tripleq23x3
import A273568Tripleq23x4
import A273568Tripleq23x5
import A273568Tripleq23x6
import A273568Tripleq23x7
import A273568Tripleq23x8
import A273568Tripleq23x9
import A273568Tripleq23x10
import A273568Tripleq23x11
import A273568Prune23r0x0
import A273568Prune23r0x1
import A273568Prune23r0x2
import A273568Prune23r0x3
import A273568Prune23r0x4
import A273568Prune23r0x5
import A273568Prune23r0x6
import A273568Prune23r0x7
import A273568Prune23r0x8
import A273568Prune23r0x9
import A273568Prune23r0x10
import A273568Prune23r0x11
import A273568Prune23r1x0
import A273568Prune23r1x1
import A273568Prune23r1x2
import A273568Prune23r1x3
import A273568Prune23r1x4
import A273568Prune23r1x5
import A273568Prune23r1x6
import A273568Prune23r1x7
import A273568Prune23r1x8
import A273568Prune23r1x9
import A273568Prune23r1x10
import A273568Prune23r1x11
import A273568Prune23r2x0
import A273568Prune23r2x1
import A273568Prune23r2x2
import A273568Prune23r2x3
import A273568Prune23r2x4
import A273568Prune23r2x5
import A273568Prune23r2x6
import A273568Prune23r2x7
import A273568Prune23r2x8
import A273568Prune23r2x9
import A273568Prune23r2x10
import A273568Prune23r2x11
import A273568Prune23r3x0
import A273568Prune23r3x1
import A273568Prune23r3x2
import A273568Prune23r3x3
import A273568Prune23r3x4
import A273568Prune23r3x5
import A273568Prune23r3x6
import A273568Prune23r3x7
import A273568Prune23r3x8
import A273568Prune23r3x9
import A273568Prune23r3x10
import A273568Prune23r3x11
namespace Sun273568.Prune23
open Mark Triples
set_option maxHeartbeats 25000000
set_option maxRecDepth 32000

theorem geometry : FaceData layer0 := by
  intro x hx
  simp only [book0,List.mem_cons,List.not_mem_nil,or_false] at hx
  rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨⟨_,_,okq23x0f0,by decide +kernel⟩,
      ⟨_,_,okq23x0f1,by decide +kernel⟩,
      ⟨_,_,okq23x0f2,by decide +kernel⟩,
      ⟨_,_,okq23x0f3,by decide +kernel⟩,
      ⟨_,_,okq23x0f4,by decide +kernel⟩,
      ⟨_,_,okq23x0f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x1f0,by decide +kernel⟩,
      ⟨_,_,okq23x1f1,by decide +kernel⟩,
      ⟨_,_,okq23x1f2,by decide +kernel⟩,
      ⟨_,_,okq23x1f3,by decide +kernel⟩,
      ⟨_,_,okq23x1f4,by decide +kernel⟩,
      ⟨_,_,okq23x1f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x2f0,by decide +kernel⟩,
      ⟨_,_,okq23x2f1,by decide +kernel⟩,
      ⟨_,_,okq23x2f2,by decide +kernel⟩,
      ⟨_,_,okq23x2f3,by decide +kernel⟩,
      ⟨_,_,okq23x2f4,by decide +kernel⟩,
      ⟨_,_,okq23x2f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x3f0,by decide +kernel⟩,
      ⟨_,_,okq23x3f1,by decide +kernel⟩,
      ⟨_,_,okq23x3f2,by decide +kernel⟩,
      ⟨_,_,okq23x3f3,by decide +kernel⟩,
      ⟨_,_,okq23x3f4,by decide +kernel⟩,
      ⟨_,_,okq23x3f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x4f0,by decide +kernel⟩,
      ⟨_,_,okq23x4f1,by decide +kernel⟩,
      ⟨_,_,okq23x4f2,by decide +kernel⟩,
      ⟨_,_,okq23x4f3,by decide +kernel⟩,
      ⟨_,_,okq23x4f4,by decide +kernel⟩,
      ⟨_,_,okq23x4f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x5f0,by decide +kernel⟩,
      ⟨_,_,okq23x5f1,by decide +kernel⟩,
      ⟨_,_,okq23x5f2,by decide +kernel⟩,
      ⟨_,_,okq23x5f3,by decide +kernel⟩,
      ⟨_,_,okq23x5f4,by decide +kernel⟩,
      ⟨_,_,okq23x5f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x6f0,by decide +kernel⟩,
      ⟨_,_,okq23x6f1,by decide +kernel⟩,
      ⟨_,_,okq23x6f2,by decide +kernel⟩,
      ⟨_,_,okq23x6f3,by decide +kernel⟩,
      ⟨_,_,okq23x6f4,by decide +kernel⟩,
      ⟨_,_,okq23x6f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x7f0,by decide +kernel⟩,
      ⟨_,_,okq23x7f1,by decide +kernel⟩,
      ⟨_,_,okq23x7f2,by decide +kernel⟩,
      ⟨_,_,okq23x7f3,by decide +kernel⟩,
      ⟨_,_,okq23x7f4,by decide +kernel⟩,
      ⟨_,_,okq23x7f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x8f0,by decide +kernel⟩,
      ⟨_,_,okq23x8f1,by decide +kernel⟩,
      ⟨_,_,okq23x8f2,by decide +kernel⟩,
      ⟨_,_,okq23x8f3,by decide +kernel⟩,
      ⟨_,_,okq23x8f4,by decide +kernel⟩,
      ⟨_,_,okq23x8f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x9f0,by decide +kernel⟩,
      ⟨_,_,okq23x9f1,by decide +kernel⟩,
      ⟨_,_,okq23x9f2,by decide +kernel⟩,
      ⟨_,_,okq23x9f3,by decide +kernel⟩,
      ⟨_,_,okq23x9f4,by decide +kernel⟩,
      ⟨_,_,okq23x9f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x10f0,by decide +kernel⟩,
      ⟨_,_,okq23x10f1,by decide +kernel⟩,
      ⟨_,_,okq23x10f2,by decide +kernel⟩,
      ⟨_,_,okq23x10f3,by decide +kernel⟩,
      ⟨_,_,okq23x10f4,by decide +kernel⟩,
      ⟨_,_,okq23x10f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq23x11f0,by decide +kernel⟩,
      ⟨_,_,okq23x11f1,by decide +kernel⟩,
      ⟨_,_,okq23x11f2,by decide +kernel⟩,
      ⟨_,_,okq23x11f3,by decide +kernel⟩,
      ⟨_,_,okq23x11f4,by decide +kernel⟩,
      ⟨_,_,okq23x11f5,by decide +kernel⟩⟩

theorem sweep0 : Round layer0 layer1 := by
  intro x hx
  simp only [book0,List.mem_cons,List.not_mem_nil,or_false] at hx
  rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨_,okr0x0⟩
  · exact ⟨_,okr0x1⟩
  · exact ⟨_,okr0x2⟩
  · exact ⟨_,okr0x3⟩
  · exact ⟨_,okr0x4⟩
  · exact ⟨_,okr0x5⟩
  · exact ⟨_,okr0x6⟩
  · exact ⟨_,okr0x7⟩
  · exact ⟨_,okr0x8⟩
  · exact ⟨_,okr0x9⟩
  · exact ⟨_,okr0x10⟩
  · exact ⟨_,okr0x11⟩

theorem sweep1 : Round layer1 layer2 := by
  intro x hx
  simp only [book0,List.mem_cons,List.not_mem_nil,or_false] at hx
  rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨_,okr1x0⟩
  · exact ⟨_,okr1x1⟩
  · exact ⟨_,okr1x2⟩
  · exact ⟨_,okr1x3⟩
  · exact ⟨_,okr1x4⟩
  · exact ⟨_,okr1x5⟩
  · exact ⟨_,okr1x6⟩
  · exact ⟨_,okr1x7⟩
  · exact ⟨_,okr1x8⟩
  · exact ⟨_,okr1x9⟩
  · exact ⟨_,okr1x10⟩
  · exact ⟨_,okr1x11⟩

theorem sweep2 : Round layer2 layer3 := by
  intro x hx
  simp only [book0,List.mem_cons,List.not_mem_nil,or_false] at hx
  rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨_,okr2x0⟩
  · exact ⟨_,okr2x1⟩
  · exact ⟨_,okr2x2⟩
  · exact ⟨_,okr2x3⟩
  · exact ⟨_,okr2x4⟩
  · exact ⟨_,okr2x5⟩
  · exact ⟨_,okr2x6⟩
  · exact ⟨_,okr2x7⟩
  · exact ⟨_,okr2x8⟩
  · exact ⟨_,okr2x9⟩
  · exact ⟨_,okr2x10⟩
  · exact ⟨_,okr2x11⟩

theorem sweep3 : Round layer3 layer4 := by
  intro x hx
  simp only [book0,List.mem_cons,List.not_mem_nil,or_false] at hx
  rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨_,okr3x0⟩
  · exact ⟨_,okr3x1⟩
  · exact ⟨_,okr3x2⟩
  · exact ⟨_,okr3x3⟩
  · exact ⟨_,okr3x4⟩
  · exact ⟨_,okr3x5⟩
  · exact ⟨_,okr3x6⟩
  · exact ⟨_,okr3x7⟩
  · exact ⟨_,okr3x8⟩
  · exact ⟨_,okr3x9⟩
  · exact ⟨_,okr3x10⟩
  · exact ⟨_,okr3x11⟩

theorem stored : Final layer4 := by
  intro x hx
  simp only [book0,List.mem_cons,List.not_mem_nil,or_false] at hx
  rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨_,saved0⟩
  · exact ⟨_,saved1⟩
  · exact ⟨_,saved2⟩
  · exact ⟨_,saved3⟩
  · exact ⟨_,saved4⟩
  · exact ⟨_,saved5⟩
  · exact ⟨_,saved6⟩
  · exact ⟨_,saved7⟩
  · exact ⟨_,saved8⟩
  · exact ⟨_,saved9⟩
  · exact ⟨_,saved10⟩
  · exact ⟨_,saved11⟩

theorem family_done : Solved set7 :=
  finish (advance (advance (advance (advance (initial geometry) sweep0) sweep1) sweep2) sweep3) stored

#print axioms family_done
#check family_done
end Sun273568.Prune23

