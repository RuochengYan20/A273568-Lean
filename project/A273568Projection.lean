import A273568MarkDefs

namespace Sun273568.Mark
open Walk

/-- Retain precisely the residue and line data known after a rotation. -/
def projection (a : Label) := (a.x,a.lines,a.back)

def packV (v : Vec) : Nat := v.1.toNat*1024+v.2.1.toNat*32+v.2.2.toNat

def fingerprint (z : Vec × List (Int × Vec) × Vec) : Nat :=
  z.2.1.foldl (fun h q => h*1048576 + q.1.toNat*32768 + packV q.2)
    (packV z.1*32768 + packV z.2.2)

inductive Index where
  | nil
  | node (k : Nat) (d : Vec) (l r : Index)

def lookup (k : Nat) : Index → Vec
  | .nil => zero
  | .node i d l r => if k == i then d else if k < i then lookup k l else lookup k r

def matchesKey (b : Book) (table : Index) (i : Nat) : Bool :=
  let a := decode b i
  lookup (fingerprint (projection a)) table == a.go

def both (b : Book) (table : Index) (g : Component) :=
  (g.incoming ++ g.loop).all (fun e => matchesKey b table e.src && matchesKey b table e.dst)

end Sun273568.Mark