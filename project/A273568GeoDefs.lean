import A273568Cycles
import A273568Sieve
namespace Sun273568.Geo

def cut (p : Int) (v : Vec) : Vec := (v.1%p,v.2.1%p,v.2.2%p)

def unpack (p i : Nat) : Vec := (↑(i%p),↑(i/p%p),↑(i/p/p%p))

def orth (M : Mat) (h : Int) : Bool :=
  right (act M (1,0,0)) M == (h^2,0,0) &&
  right (act M (0,1,0)) M == (0,h^2,0) &&
  right (act M (0,0,1)) M == (0,0,h^2)

def norm9 (i : Nat) := let v := unpack 9 i; dot v v % 3 == 2
def norm5 (i : Nat) := let v := unpack 5 i; let r := dot v v % 5; r == 0 || r == 1 || r == 4
def wanted := repeatBits 729 (bits norm9 729) 7 &&& repeatBits 125 (bits norm5 125) 10 &&& ((1 <<< 91125)-1)

def plane (p : Nat) (d : Vec) (i : Nat) := dot d (unpack p i) % (p : Int) == 0

structure Move where
  M : Mat
  d : Vec
  s : Vec
  e : Vec
  t : Vec

def rows (p : Int) (M : Mat) (d s : Vec) : Bool :=
  cut p M.1 == cut p (scale s.1 d) &&
  cut p M.2.1 == cut p (scale s.2.1 d) &&
  cut p M.2.2 == cut p (scale s.2.2 d)

def cover (a : Move) :=
  repeatBits 729 (bits (plane 9 a.d) 729) 7 &&& repeatBits 125 (bits (plane 5 a.e) 125) 10

def lo (f b r : Vec) : Int :=
  dot f b - ((f.1.natAbs : Int)*r.1 + (f.2.1.natAbs : Int)*r.2.1 + (f.2.2.natAbs : Int)*r.2.2)
def hi (b r : Vec) : Int :=
  ((b.1.natAbs : Int)+r.1)^2 + ((b.2.1.natAbs : Int)+r.2.1)^2 + ((b.2.2.natAbs : Int)+r.2.2)^2

def valid (x b r : Vec) (a : Move) : Bool :=
  let f := right (-1,-2,4) a.M
  let g := right (1,-4,-2) a.M
  let j := right (4,1,1) a.M
  let u := right (2,-1,1) a.M
  orth a.M 45 && rows 9 a.M a.d a.s && rows 5 a.M a.e a.t &&
  ((dot f x + 45)%11 == 0) && ((dot g x + 45)%11 == 0) &&
  (decide (0 ≤ lo f b r) || decide (0 ≤ lo g b r)) &&
  decide (0 ≤ lo j b r) && decide (0 ≤ lo u b r) &&
  decide (16*45^2*hi b r ≤ (8*lo u b r)^2)

def union : List Move → Nat
  | [] => 0
  | a::as => cover a ||| union as

inductive Tree where
  | leaf (moves : List Move)
  | branch (a b c d : Tree)

def child (b r : Vec) (i j k : Int) : Vec :=
  (2*b.1+i*r.1,2*b.2.1+j*r.2.1,2*b.2.2+k*r.2.2)

def ok (x : Vec) (b r : Vec) : Tree → Bool
  | .leaf l => l.all (valid x b r) && ((union l &&& wanted) == wanted)
  | .branch a c d e =>
    ok x (child b r 1 1 1) r a && ok x (child b r 1 (-1) (-1)) r c &&
    ok x (child b r (-1) 1 (-1)) r d && ok x (child b r (-1) (-1) 1) r e

end Sun273568.Geo