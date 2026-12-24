import A273568Locate
import A273568Pass27

namespace Sun273568.Batch

set_option maxRecDepth 6000 in
set_option maxHeartbeats 2000000 in
theorem rows27 : AllRows 21 bands27 :=
  consRows (lo := 21) (noneReady 22)
    (consRows (lo := 22) (grouped 23 group23 valid23)
    (consRows (lo := 23) (grouped 24 group24 valid24)
    (consRows (lo := 24) (grouped 25 group25 valid25)
    (consRows (lo := 25) (grouped 26 group26 valid26)
    (consRows (lo := 26) (grouped 27 group27 valid27)
    (noRows 27))))))

theorem band27 (r : Nat) (hr : r < 3231615) (hit : (through 27).testBit r = true) :
    (through 21).testBit r = true ∨
      ∃ k, k ≤ 27 ∧ (through k).testBit r = true ∧ Starts k r := by
  have hlen : 21 + bands27.length = 27 := by rfl
  have hh := descend 21 bands27 r hr pass27 rows27
  rw [hlen] at hh
  exact hh hit

end Sun273568.Batch
#print axioms Sun273568.Batch.band27
