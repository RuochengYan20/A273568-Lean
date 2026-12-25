import A273568QuadBridge

namespace Sun273568.Quad
variable {p q : Nat} {D E : List Vec} {x b r : Vec}
  {prev mid post : Nat} {us vs : List Nat}

theorem accum_append (us vs : List Nat) :
    accum p q D E x b r (us ++ vs) =
    accum p q D E x b r us ||| accum p q D E x b r vs := by
  induction us with
  | nil => simp [accum]
  | cons u us ih => simp only [List.cons_append,accum,ih,Nat.or_assoc]

theorem chain (a : prev ||| accum p q D E x b r us = mid)
    (c : mid ||| accum p q D E x b r vs = post) :
    prev ||| accum p q D E x b r (us ++ vs) = post := by
  rw [accum_append,← Nat.or_assoc,a,c]

#print axioms chain
end Sun273568.Quad

