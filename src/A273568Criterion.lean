import A273568Header
import A273568Sieve

namespace Sun273568.Batch

def passes (lo : Nat) : List Nat → Bool
  | [] => true
  | b::bs =>
    let hits := through (lo+1) &&& full
    ((hits &&& (through lo ||| b)) == hits) && passes (lo+1) bs

def Ready (m a : Nat) : Prop :=
  ∀ r, a.testBit r = true → ∃ b : Block, ∃ i, test b = true ∧ i < b.w ∧
    read i b.first < 106463231 ∧ read i b.first % 2 = 1 ∧
    260*m^6 ≤ 22*(read i b.first+6463230*b.h) ∧ read i b.first%3231615 = r

def AllRows (lo : Nat) : List Nat → Prop
  | [] => True
  | b::bs => Ready (lo+1) b ∧ AllRows (lo+1) bs

end Sun273568.Batch
