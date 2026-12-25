import A273568Strips
namespace Sun273568.Strips
def chunk (stop v : Nat) : List Band → Bool
  | [] => v == stop
  | b :: bs => cover v b && chunk stop (v+3840*b.1) bs

inductive Chain : Nat → Prop
  | last {v : Nat} {r : Row} (h : scan r v [] = true) : Chain v
  | more {v stop : Nat} {bs : List Band} (h : chunk stop v bs = true)
      (next : Chain stop) : Chain v

end Sun273568.Strips
