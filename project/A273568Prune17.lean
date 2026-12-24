import A273568PruneProof
import A273568Tripleq17x0
import A273568Tripleq17x1
import A273568Tripleq17x2
import A273568Tripleq17x3
import A273568Tripleq17x4
import A273568Tripleq17x5
import A273568Tripleq17x6
import A273568Tripleq17x7
import A273568Tripleq17x8
import A273568Tripleq17x9
import A273568Tripleq17x10
import A273568Tripleq17x11
import A273568Pruner0x0
import A273568Pruner0x1
import A273568Pruner0x2
import A273568Pruner0x3
import A273568Pruner0x4
import A273568Pruner0x5
import A273568Pruner0x6
import A273568Pruner0x7
import A273568Pruner0x8
import A273568Pruner0x9
import A273568Pruner0x10
import A273568Pruner0x11
import A273568Pruner1x0
import A273568Pruner1x1
import A273568Pruner1x2
import A273568Pruner1x3
import A273568Pruner1x4
import A273568Pruner1x5
import A273568Pruner1x6
import A273568Pruner1x7
import A273568Pruner1x8
import A273568Pruner1x9
import A273568Pruner1x10
import A273568Pruner1x11

namespace Sun273568.Prune17
open Mark Triples
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

theorem geometry : FaceData layer0 := by
  intro x hx
  simp only [book0,List.mem_cons,List.not_mem_nil,or_false] at hx
  rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨⟨_,_,okq17x0f0,by decide +kernel⟩,
      ⟨_,_,okq17x0f1,by decide +kernel⟩,
      ⟨_,_,okq17x0f2,by decide +kernel⟩,
      ⟨_,_,okq17x0f3,by decide +kernel⟩,
      ⟨_,_,okq17x0f4,by decide +kernel⟩,
      ⟨_,_,okq17x0f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x1f0,by decide +kernel⟩,
      ⟨_,_,okq17x1f1,by decide +kernel⟩,
      ⟨_,_,okq17x1f2,by decide +kernel⟩,
      ⟨_,_,okq17x1f3,by decide +kernel⟩,
      ⟨_,_,okq17x1f4,by decide +kernel⟩,
      ⟨_,_,okq17x1f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x2f0,by decide +kernel⟩,
      ⟨_,_,okq17x2f1,by decide +kernel⟩,
      ⟨_,_,okq17x2f2,by decide +kernel⟩,
      ⟨_,_,okq17x2f3,by decide +kernel⟩,
      ⟨_,_,okq17x2f4,by decide +kernel⟩,
      ⟨_,_,okq17x2f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x3f0,by decide +kernel⟩,
      ⟨_,_,okq17x3f1,by decide +kernel⟩,
      ⟨_,_,okq17x3f2,by decide +kernel⟩,
      ⟨_,_,okq17x3f3,by decide +kernel⟩,
      ⟨_,_,okq17x3f4,by decide +kernel⟩,
      ⟨_,_,okq17x3f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x4f0,by decide +kernel⟩,
      ⟨_,_,okq17x4f1,by decide +kernel⟩,
      ⟨_,_,okq17x4f2,by decide +kernel⟩,
      ⟨_,_,okq17x4f3,by decide +kernel⟩,
      ⟨_,_,okq17x4f4,by decide +kernel⟩,
      ⟨_,_,okq17x4f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x5f0,by decide +kernel⟩,
      ⟨_,_,okq17x5f1,by decide +kernel⟩,
      ⟨_,_,okq17x5f2,by decide +kernel⟩,
      ⟨_,_,okq17x5f3,by decide +kernel⟩,
      ⟨_,_,okq17x5f4,by decide +kernel⟩,
      ⟨_,_,okq17x5f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x6f0,by decide +kernel⟩,
      ⟨_,_,okq17x6f1,by decide +kernel⟩,
      ⟨_,_,okq17x6f2,by decide +kernel⟩,
      ⟨_,_,okq17x6f3,by decide +kernel⟩,
      ⟨_,_,okq17x6f4,by decide +kernel⟩,
      ⟨_,_,okq17x6f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x7f0,by decide +kernel⟩,
      ⟨_,_,okq17x7f1,by decide +kernel⟩,
      ⟨_,_,okq17x7f2,by decide +kernel⟩,
      ⟨_,_,okq17x7f3,by decide +kernel⟩,
      ⟨_,_,okq17x7f4,by decide +kernel⟩,
      ⟨_,_,okq17x7f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x8f0,by decide +kernel⟩,
      ⟨_,_,okq17x8f1,by decide +kernel⟩,
      ⟨_,_,okq17x8f2,by decide +kernel⟩,
      ⟨_,_,okq17x8f3,by decide +kernel⟩,
      ⟨_,_,okq17x8f4,by decide +kernel⟩,
      ⟨_,_,okq17x8f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x9f0,by decide +kernel⟩,
      ⟨_,_,okq17x9f1,by decide +kernel⟩,
      ⟨_,_,okq17x9f2,by decide +kernel⟩,
      ⟨_,_,okq17x9f3,by decide +kernel⟩,
      ⟨_,_,okq17x9f4,by decide +kernel⟩,
      ⟨_,_,okq17x9f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x10f0,by decide +kernel⟩,
      ⟨_,_,okq17x10f1,by decide +kernel⟩,
      ⟨_,_,okq17x10f2,by decide +kernel⟩,
      ⟨_,_,okq17x10f3,by decide +kernel⟩,
      ⟨_,_,okq17x10f4,by decide +kernel⟩,
      ⟨_,_,okq17x10f5,by decide +kernel⟩⟩
  · exact ⟨⟨_,_,okq17x11f0,by decide +kernel⟩,
      ⟨_,_,okq17x11f1,by decide +kernel⟩,
      ⟨_,_,okq17x11f2,by decide +kernel⟩,
      ⟨_,_,okq17x11f3,by decide +kernel⟩,
      ⟨_,_,okq17x11f4,by decide +kernel⟩,
      ⟨_,_,okq17x11f5,by decide +kernel⟩⟩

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

theorem stored : Final layer2 := by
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

theorem first_family : Solved set0 :=
  finish (advance (advance (initial geometry) sweep0) sweep1) stored

def Remaining : Prop :=
  ∀ F ∈ [set1,set2,set3,set4,set5,set6,set7,set8,set9], Solved F

theorem combine (h : Remaining) : Lines.LineTables := by
  intro F hf
  rcases List.mem_cons.mp hf with rfl|hf
  · exact first_family
  · exact h F hf

#print axioms geometry
#print axioms sweep0
#print axioms sweep1
#print axioms stored
#print axioms first_family
#print axioms combine
#check first_family
end Sun273568.Prune17

