import A273568Field3
import A273568Field5
import A273568Strips

namespace Sun273568.Panels
open Geo Field

structure Entry where
  mat : Mat
  i : Nat
  j : Nat
  k : Nat

/-- Zero leaves the corresponding prime unused. -/
def dir (D : List Vec) (i : Nat) : Vec :=
  if i == 0 then (0,0,0) else D[i-1]?.getD (0,0,0)

def multiple (q : Int) (A : Mat) (d : Vec) :=
  rows q A d (Mark.scalar A.1 d, Mark.scalar A.2.1 d, Mark.scalar A.2.2 d)

def valid (p : Nat) (D : List Vec) (C : Nat) (x b r : Vec) (a : Entry) : Bool :=
  let H := 15*(p:Int)
  let M := a.mat
  let f := right (-1,-2,4) M
  let g := right (1,-4,-2) M
  let j := right (4,1,1) M
  let u := right (2,-1,1) M
  orth M H && multiple 3 M (dir dirs3 a.i) &&
    multiple 5 M (dir dirs5 a.j) && multiple p M (dir D a.k) &&
    ((dot f x + H)%11 == 0) && ((dot g x + H)%11 == 0) &&
    (decide (0 ≤ lo f b r) || decide (0 ≤ lo g b r)) &&
    decide (0 ≤ lo j b r) && decide (0 ≤ lo u b r) &&
    decide (16*H^2*hi b r ≤ ((C:Int)*lo u b r)^2)

/-- Bits at position 256*(4*j+i)+k use zero-based direction numbers.
    Each direction at p occupies one bit. The other two select a block. -/
def lane (w n i : Nat) :=
  if i == 0 then Strips.low (w*n) else Strips.low w <<< (w*(i-1))

def mask (a : Entry) : Nat :=
  lane 1024 6 a.j &&& repeatBits 1024 (lane 256 4 a.i) 3 &&&
    repeatBits 256 (lane 1 256 a.k) 5

def total : List Entry → Nat
  | [] => 0
  | a::as => mask a ||| total as

def slice (m i j : Nat) := m >>> (256*(4*j+i))

def enough (p m : Nat) :=
  let full := Strips.low (p+1)
  let a := m &&& full
  let k := (full - a).log2
  (a ||| (1 <<< k)) == full

def test (p : Nat) (s : Bool) (m : Nat) : Bool :=
  (List.range 4).all fun i =>
    (List.range 6).all fun j =>
      let y := slice m i j
      if s then (List.range j).all (fun k => enough p (y ||| slice m i k))
      else enough p (y ||| y)

inductive Tree where
  | leaf (entries : List Entry)
  | split (u v w z : Tree)

def certify (p : Nat) (D : List Vec) (C : Nat) (s : Bool) (x b r : Vec) : Tree → Bool
  | .leaf es => es.all (valid p D C x b r) && test p s (total es)
  | .split u v w z =>
    certify p D C s x (child b r 1 1 1) r u &&
    certify p D C s x (child b r 1 (-1) (-1)) r v &&
    certify p D C s x (child b r (-1) 1 (-1)) r w &&
    certify p D C s x (child b r (-1) (-1) 1) r z

end Sun273568.Panels
