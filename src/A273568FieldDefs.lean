import A273568MarkDefs
namespace Sun273568.Field
open Sun273568.Mark

def probes (p : Nat) : List Vec :=
  (0,0,0) :: (0,0,1) ::
  ((List.range p).map (fun (c : Nat) => ((0,1,(c:Int)) : Vec))) ++
  ((List.range p).flatMap fun (b : Nat) => (List.range p).map (fun (c : Nat) => ((1,(b:Int),(c:Int)) : Vec)))

def hits (p : Int) (v : Vec) (D : List Vec) :=
  D.filter (fun d => dot d v % p == 0)

def sqTest (p : Nat) (v : Vec) (j : Nat) :=
  (dot v v + (j:Int)^2) % (p:Int) == 0

def probeTest (p : Nat) (D : List Vec) (v : Vec) :=
  let H := hits p v D
  (!(List.range p).any (sqTest p v) || decide (1 ≤ H.length)) &&
  (!(List.range p).any (fun j => j != 0 && sqTest p v j) || decide (2 ≤ H.length))

def table (p : Nat) (D : List Vec) :=
  (probes p).all (probeTest p D) && decide D.Nodup
end Sun273568.Field