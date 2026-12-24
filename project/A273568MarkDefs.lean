import A273568WalkDefs

namespace Sun273568.Mark
open Walk Geo

structure Label where
  x : Vec
  lines : List (Int × Vec)
  back : Vec
  go : Vec

structure Book where
  p : Nat
  stride : Nat
  size : Nat
  reps : List Vec
  dirs : List Vec
  other : List (Nat × Nat × Nat × List Vec)

def zero : Vec := (0,0,0)
def unpackLine (id : Nat) (entry : Nat × Nat × Nat × List Vec) : List (Int × Vec) :=
  let (p,s,k,dirs) := entry
  let i := id / s
  let a := dirs[i%(p+1)]?.getD zero
  let b := dirs[i/(p+1)%(p+1)]?.getD zero
  if k == 1 then [(p,a)] else [(p,a),(p,b)]

def decode (b : Book) (key : Nat) : Label :=
  let id := key / (b.p+1)
  let a := key % (b.p+1)
  let i := id / b.stride % (b.p+1)
  let j := id / b.stride / (b.p+1) % (b.p+1)
  ⟨b.reps[id / b.size]?.getD zero,b.other.flatMap (unpackLine id),
    b.dirs[if a == i then j else i]?.getD zero,b.dirs[a]?.getD zero⟩

def scalar (r v : Vec) : Int :=
  if v.1 == 1 then r.1 else if v.2.1 == 1 then r.2.1 else r.2.2

def aligned (q : Int) (r v : Vec) : Bool :=
  cut q r == cut q (scale (scalar r v) v)

def pushed (p : Int) (M : Mat) (L : List (Int × Vec)) (a : Int × Vec) : Bool :=
  a.1.natAbs.gcd p.natAbs == 1 &&
  L.any (fun b => a.1 == b.1 && aligned a.1 (right a.2 M) b.2)

def check (p : Int) (a b : Label) (M : Mat) : Bool :=
  let r := right b.back M
  let k := scalar r a.go
  (p.natAbs.gcd 11 == 1) && (p.natAbs.gcd 2 == 1) &&
  aligned p M.1 a.go && aligned p M.2.1 a.go && aligned p M.2.2 a.go &&
  (cut 11 (act M a.x) == cut 11 (scale p b.x)) &&
  (cut 2 (act M (0,1,1)) == cut 2 (scale p (0,1,1))) &&
  (k%p == 0) && (cut (p*p) r == cut (p*p) (scale k a.go)) &&
  b.lines.all (pushed p M a.lines)

def valid (b : Book) (g : Component) : Bool :=
  (g.p == b.p) && (g.incoming ++ g.loop).all fun e =>
    check g.p (decode b e.src) (decode b e.dst) e.mat

end Sun273568.Mark