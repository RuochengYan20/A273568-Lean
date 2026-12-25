import A273568Vector

namespace Sun273568.Batch

abbrev Mask := Nat × Nat

def merge (a b : Mask) : Mask :=
  (a.1, if a.1 ≤ b.1 then a.2 ||| (b.2 <<< (b.1 - a.1)) else 0)

def row (m : Nat) (b : Block) (i : Nat) : Mask :=
  let n := read i b.first
  if i < b.w && n < 106463231 && n%2 == 1 &&
      260*m^6 ≤ 22*(n+6463230*b.h) then (n%3231615,1) else (3231615,0)

def cover (m : Nat) (b : Block) : Nat → Nat → Mask
  | 0, i => row m b i
  | k+1, i =>
    if i < b.w then merge (cover m b k i) (cover m b k (i+2^k)) else (3231615,0)

def move (a : Mask) := a.2 <<< a.1

def union (m : Nat) : List Block → Nat
  | [] => 0
  | b::bs => move (cover m b 15 0) ||| union m bs

end Sun273568.Batch
