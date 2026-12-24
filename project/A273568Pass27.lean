import A273568Criterion
import A273568Block23
import A273568Block24
import A273568Block25
import A273568Block26
import A273568Block27
namespace Sun273568.Batch

def bands27 : List Nat := [
  0,
  union 23 group23,
  union 24 group24,
  union 25 group25,
  union 26 group26,
  union 27 group27]

set_option maxHeartbeats 9000000 in
set_option maxRecDepth 12000 in
theorem pass27 : passes 21 bands27 = true := by decide +kernel

end Sun273568.Batch
#print axioms Sun273568.Batch.pass27
