import A273568Seed
namespace Sun273568.Strips
open Even

def two (v m : Nat) := (22*v)%5 != (4*m^6)%5

def pass (v p m b : Nat) : Bool :=
  let C := cost p (two v m)
  C != 0 && m%3 != 0 && m%11 != 0 &&
    allowed ((22*v+512-(4*m^6)%512)%512) &&
    qr 5 m v (two v m) &&
    decide (4*(1+C^2)*m^6 ≤ 22*v) &&
    (22*3840*b+4*m^6)%p == (22*v)%p

abbrev Row := Nat × List Nat
abbrev Band := Nat × List Row × List Nat
abbrev Plan := List Band × Row

def low (w : Nat) := (1 <<< w) - 1

def tile (v p d : Nat) : Nat :=
  let b := d / 256
  if pass v p (d%256) b then
    ((repeatBits p (seed p) 1) >>> b) &&& low p
  else 0

def unionBits (f : Nat → Nat) : List Nat → Nat
  | [] => 0
  | i::is => f i ||| unionBits f is

def row (v : Nat) (r : Row) := unionBits (tile v r.1) r.2

def bands (v w : Nat) : List Row → Nat
  | [] => 0
  | r::rs => repeatBits r.1 (row v r) ((w/r.1).log2+1) ||| bands v w rs

def direct (v w k : Nat) :=
  let i := (wn k - v)/3840
  if (decide (i < w) && wn k == v + 3840*i && witnessTest k) then 1 <<< i else 0

def cover (v : Nat) (b : Band) : Bool :=
  let m := low b.1
  ((bands v b.1 b.2.1 ||| unionBits (direct v b.1) b.2.2) &&& m) == m

def scan (r : Row) (v : Nat) : List Band → Bool
  | [] => r.1 != 0 && row v r == low r.1
  | b :: bs => cover v b && scan r (v+3840*b.1) bs

def start (a : Nat) := a + 3840*((cutoff a + 3839 - a)/3840)

def verify (a : Nat) (plan : Plan) := scan plan.2 (start a) plan.1

end Sun273568.Strips
