import A273568GeoDefs
namespace Sun273568.Walk

structure Arc where
  src : Nat
  dst : Nat
  mat : Mat

structure Component where
  family : Nat
  p : Nat
  index : Nat
  base : Nat
  loop : List Arc
  incoming : List Arc

def compose (A B : Mat) : Mat := (right A.1 B, right A.2.1 B, right A.2.2 B)

def product : List Arc → Mat
  | [] => ((1,0,0),(0,1,0),(0,0,1))
  | a::l => compose (product l) a.mat

def chain : Nat → List Arc → Nat → Bool
  | i, [], j => i == j
  | i, a::l, j => i == a.src && chain a.dst l j

def feeds (l : List Arc) : List Arc → Bool
  | [] => true
  | a::r => (r ++ l).any (fun b => b.src == a.dst) && feeds l r

def test (g : Component) : Bool :=
  let P := product g.loop
  match cycles[g.index]? with
  | none => false
  | some c =>
    chain g.base g.loop g.base && feeds g.loop g.incoming &&
    (g.incoming ++ g.loop).all (fun e => Geo.orth e.mat g.p) &&
    (compose P P == c.W) && (((g.p : Int)^g.loop.length)^2 == c.D)

end Sun273568.Walk