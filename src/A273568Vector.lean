import Std

namespace Sun273568.Batch

abbrev Planes := List Nat

def read (i : Nat) : Planes → Nat
  | [] => 0
  | a::as => (a.testBit i).toNat + 2 * read i as

def ones (n : Nat) : Nat := (1 <<< n) - 1

def carry : Planes → Nat → Planes
  | [], c => [c]
  | a::as, c => (a ^^^ c) :: carry as (a &&& c)

def plus : Planes → Planes → Nat → Planes
  | [], bs, c => carry bs c
  | a::as, [], c => (a ^^^ c) :: plus as [] (a &&& c)
  | a::as, b::bs, c =>
    let s := a ^^^ b
    (s ^^^ c) :: plus as bs ((a &&& b) ||| (s &&& c))

def add (x y : Planes) := plus x y 0

def gate (a : Nat) (x : Planes) := x.map (fun b => a &&& b)

def mul (y : Planes) : Planes → Planes
  | [] => []
  | a::as => add (gate a y) (0 :: mul y as)

def anyBit : Planes → Nat
  | [] => 0
  | a::as => a ||| anyBit as

def diff : Planes → Planes → Nat
  | [], bs => anyBit bs
  | a::as, [] => a ||| diff as []
  | a::as, b::bs => (a ^^^ b) ||| diff as bs

def same (n : Nat) (x y : Planes) : Bool := (diff x y &&& ones n) == 0

def num (n k : Nat) : Nat → Planes
  | 0 => []
  | j+1 => (if k%2 = 0 then 0 else ones n) :: num n (k/2) j

structure Block where
  w : Nat
  h : Nat
  first : Planes
  m : Planes
  y : Planes
  z : Planes
  s : Planes
  d : Planes

def norm (b : Block) :=
  add (0 :: add (mul b.s b.s) (mul b.d b.d)) (add (mul b.y b.y) (mul b.z b.z))

def test (b : Block) : Bool :=
  let r := norm b
  let n := b.w * (b.h - 1)
  same (b.w*b.h) (add b.s b.y) (add (mul (mul b.m b.m) b.m) (0::b.z)) &&
    same b.w r b.first &&
    same n (r.map (fun x => x >>> b.w)) (add r (num n 6463230 23))

end Sun273568.Batch
