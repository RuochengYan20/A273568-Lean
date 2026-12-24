import A273568Criterion
import A273568Block28
import A273568Block29
import A273568Block30
import A273568Block31
import A273568Block32
import A273568Block34
import A273568Block36
import A273568Block37
import A273568Block38
import A273568Block39
import A273568Block42
import A273568Block45
namespace Sun273568.Batch

def bands45 : List Nat := [
  union 28 group28,
  union 29 group29,
  union 30 group30,
  union 31 group31,
  union 32 group32,
  0,
  union 34 group34,
  0,
  union 36 group36,
  union 37 group37,
  union 38 group38,
  union 39 group39,
  0,
  0,
  union 42 group42,
  0,
  0,
  union 45 group45]

set_option maxHeartbeats 9000000 in
set_option maxRecDepth 12000 in
theorem pass45 : passes 27 bands45 = true := by decide +kernel

end Sun273568.Batch
#print axioms Sun273568.Batch.pass45
