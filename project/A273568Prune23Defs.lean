import A273568TripleDefs
import A273568LineAudit
import A273568Field23
namespace Sun273568.Prune23
open Lines Geo Mark Sun273568.Field
set_option maxHeartbeats 3000000

abbrev Layer := List (Vec × ℕ)
def live : Layer → Vec → ℕ
  | [], _ => 0
  | (y,n)::t,x => if x == y then n else live t x

def choosePair (p : ℤ) (D : List Vec) (i : ℕ) : Bundle :=
  (((List.sublistsLen 2 D)[i]?.getD []).map (fun d => (p,d))).reverse

def state (n : ℕ) : Bundle :=
  choosePair 3 dirs3 (n/4140) ++ choosePair 5 dirs5 (n/276%15) ++ choosePair 23 dirs23 (n%276)

def branch (p : ℕ) := if p == 3 then dirs3 else if p == 5 then dirs5 else dirs23

structure Cut where
  src : ℕ
  q : ℕ
  y : Vec
  rest : Bundle
  d : Vec
  b : Vec
  c : Vec
  mat : Mat
  targets : List ℕ

def dest (m : ℕ) (L : Bundle) (n : ℕ) : Bool :=
  decide (n < 24840) && !m.testBit n && (state n).all (fun a => L.contains a)

def reaches (m q : ℕ) (K : Bundle) (b : Vec) : List Vec → List ℕ → Bool
  | [], _ => true
  | _, [] => false
  | d::ds, n::ns =>
    (d == b || dest m ((q,d)::(q,b)::K) n) && reaches m q K b ds ns

def edge (H q : ℤ) (x y : Vec) (L K : Bundle) (d b c : Vec) (M : Mat) : Bool :=
  decide (0 < q) && decide (q ∣ H) && orth M q &&
  L.contains (q,d) && aligned q M.1 d && aligned q M.2.1 d && aligned q M.2.2 d &&
  (cut 11 (act M x) == cut 11 (scale q y)) &&
  (cut 2 (act M (0,1,1)) == cut 2 (scale q (0,1,1))) &&
  (cut q b == cut q (act M c)) &&
  K.all (fun a => decide (a.1 ∣ H) && pushed q M L a)

def passes (M : Layer) (x : Vec) (r : Cut) : Bool :=
  (r.q == 3 || r.q == 5 || r.q == 23) && book0.reps.contains r.y &&
  edge 345 r.q x r.y (state r.src) r.rest r.d r.b r.c r.mat &&
  reaches (live M r.y) r.q r.rest r.b (branch r.q) r.targets

def removed (M : Layer) (x : Vec) : List Cut → ℕ
  | [] => 0
  | r::l => (if passes M x r then 1 <<< r.src else 0) ||| removed M x l

def validRow (M N : Layer) (x : Vec) (l : List Cut) :=
  (live M x &&& (live N x ||| removed M x l)) == live M x

def kept (x : Vec) (n i : ℕ) :=
  let a := Mark.decode book7 i
  (Twins.keys Walk.family7).contains i && a.x == x &&
  state n == ((3,a.go)::(3,a.back)::a.lines)

def retainedMask (x : Vec) : List (ℕ × ℕ) → ℕ
  | [] => 0
  | (n,i)::l => (if kept x n i then 1 <<< n else 0) ||| retainedMask x l

end Sun273568.Prune23

