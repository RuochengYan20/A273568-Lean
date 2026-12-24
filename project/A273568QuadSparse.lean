import A273568QuadDefs
namespace Sun273568.Quad
open Strips
/-- B[a-1][b-1] lists the lower-left corners of exceptional rectangles
    with side lengths a and b. Missing lists denote empty sets. -/
abbrev Exceptions := List (List (List Nat))

def flags : List Nat → Nat
  | [] => 0
  | i::l => (1 <<< i) ||| flags l

def bucket (B : Exceptions) (a b : Nat) :=
  (B[a-1]?.getD [])[b-1]?.getD []

def down (w m : Nat) : Nat → Nat
  | 0 => m
  | k+1 =>
    let u := down w m k
    u ||| (u >>> (w*2^k))

def bars (P a m : Nat) :=
  m &&& (m >>> (24*a)) &&& repeatBits (24*P) (low (24*(P-a))) 5

def checkRow (P Q m : Nat) (B : Exceptions) (a : Nat) :=
  let w := 24*P
  let h := bars P a m
  (h &&& down w (h >>> w) 5 == 0) ||
    (List.range (Q-1)).all (fun t =>
      let c := h &&& (h >>> (w*(t+1)))
      c == 0 || (c &&& flags (bucket B a (t+1))) == c)

def sparse (P Q mask : Nat) (B : Exceptions) :=
  let m := low (24*P*Q) ^^^ mask
  (List.range (P-1)).all (fun j => checkRow P Q m B (j+1))

inductive Plan where
  | leaf (l : List Cell)
  | split (l : List Cell) (u v w t : Plan)

def verify (p q : Nat) (D E : List Vec) (x b r : Vec) (B : Exceptions) (prev : Nat) : Plan → Bool
  | .leaf l => sparse D.length E.length (prev ||| score p q D E x b r l) B
  | .split l a c d e =>
    let s := prev ||| score p q D E x b r l
    verify p q D E x (Geo.child b r 1 1 1) r B s a &&
    verify p q D E x (Geo.child b r 1 (-1) (-1)) r B s c &&
    verify p q D E x (Geo.child b r (-1) 1 (-1)) r B s d &&
    verify p q D E x (Geo.child b r (-1) (-1) 1) r B s e
end Sun273568.Quad

