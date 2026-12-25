import A273568TripleDefs

namespace Sun273568.Quad
open Geo Panels Strips Sun273568.Field

structure Cell where
  mat : Mat
  i : Nat
  j : Nat
  k : Nat
  l : Nat

def hit (p q : Nat) (D E : List Vec) (x b r : Vec) (a : Cell) : Bool :=
  let H := 15*(p:Int)*(q:Int)
  let M := a.mat
  let f := right (-1,-2,4) M
  let g := right (1,-4,-2) M
  let j := right (4,1,1) M
  let u := right (2,-1,1) M
  decide (a.j ≤ 6) && orth M H && (cut 2 (act M (0,1,1)) == cut 2 (scale H (0,1,1))) &&
    multiple 3 M (dir dirs3 a.i) && multiple 5 M (dir dirs5 a.j) &&
    multiple p M (dir D a.k) && multiple q M (dir E a.l) &&
    ((dot f x + H)%11 == 0) && ((dot g x + H)%11 == 0) &&
    (decide (0 ≤ lo f b r) || decide (0 ≤ lo g b r)) &&
    decide (0 ≤ lo j b r) && decide (0 ≤ lo u b r) &&
    decide (16*H^2*hi b r ≤ (8*lo u b r)^2)

/-- The raw grid uses one direction at each prime. The two smallest
    primes occupy a block of 24 bits. -/
def mask (D E : List Vec) (a : Cell) :=
  let w := 24*D.length
  lane w E.length a.l &&&
    repeatBits w (lane 24 D.length a.k) 5 &&&
    repeatBits 24 (lane 4 6 a.j &&& repeatBits 4 (lane 1 4 a.i) 3) 10

def score (p q : Nat) (D E : List Vec) (x b r : Vec) : List Cell → Nat
  | [] => 0
  | a::l => (if hit p q D E x b r a then mask D E a else 0) ||| score p q D E x b r l

def sectionBits (w m i : Nat) := (m >>> (w*i)) &&& low w

def rowPair (w : Nat) (f : Vec → Nat) : List Vec → Nat
  | [a,b] => f a &&& f b
  | _ => low w

def pack (w : Nat) (f : List Vec → Nat) : List (List Vec) → Nat
  | [] => 0
  | t::ts => f t ||| (pack w f ts <<< w)

def expand (w : Nat) (D : List Vec) (f : Vec → Nat) :=
  pack w (rowPair w f) (List.sublistsLen 2 D)

/-- Form the possible failures at p before pairing the directions at q. -/
def missing (D E : List Vec) (m : Nat) :=
  let w := 24*D.length
  let absent := low (w*E.length) ^^^ m
  let rows := fun e =>
    let s := sectionBits w absent (E.idxOf e)
    if s == 0 then 0 else expand 24 D (fun d => sectionBits 24 s (D.idxOf d))
  expand (24*Triples.width D) E rows

inductive Tree where
  | leaf (l : List Cell)
  | split (l : List Cell) (a b c d : Tree)

def failures (p q : Nat) (D E : List Vec) (x b r : Vec) (prev : Nat) : Tree → Nat
  | .leaf l => missing D E (prev ||| score p q D E x b r l)
  | .split l a c d e =>
    let s := prev ||| score p q D E x b r l
    failures p q D E x (child b r 1 1 1) r s a |||
    failures p q D E x (child b r 1 (-1) (-1)) r s c |||
    failures p q D E x (child b r (-1) 1 (-1)) r s d |||
    failures p q D E x (child b r (-1) (-1) 1) r s e
end Sun273568.Quad

