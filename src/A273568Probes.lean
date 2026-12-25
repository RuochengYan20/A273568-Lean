import A273568Panels
namespace Sun273568.Panels
open Field

def sqs (p : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => sqs p k ||| (1 <<< ((k+1)^2%p))

def hintDir (t k : Nat) : Vec :=
  let a := t >>> (24*k)
  (↑(a%256),↑(a/256%256),↑(a/65536%256))

def hintHit (p t : Nat) (v : Vec) (k : Nat) : Bool :=
  decide (k < p+1) && (dot (hintDir t k) v % (p:Int) == 0)

def probeOK (p t : Nat) (v : Vec) (h : Nat) : Bool :=
  let i := h%256
  let j := h/256%256
  !(sqs p (p-1)).testBit ((-dot v v % (p:Int)).toNat) ||
    (i != j && hintHit p t v i && hintHit p t v j)

def checkRow (p t x y hints : Nat) : Bool :=
  (List.range p).all (fun z =>
    probeOK p t (x,y,z) (hints >>> (16*z)))

def checkRows (p t : Nat) : List (Nat × Nat) → Bool
  | [] => true
  | (i,h)::L => checkRow p t 1 i h && checkRows p t L

def checkSupply (p : Nat) (D : List Vec) (t top : Nat) (L : List (Nat × Nat)) : Bool :=
  (List.range (p+1)).map (hintDir t) == D &&
    L.map Prod.fst == List.range p &&
    probeOK p t (0,0,1) (top >>> (16*p)) &&
    checkRow p t 0 1 top && checkRows p t L

end Sun273568.Panels
