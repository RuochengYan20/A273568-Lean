import A273568QuadTarget
import A273568QuadFace

namespace Sun273568.Quad
open Mark Sun273568.Field
set_option maxHeartbeats 5000000
set_option maxRecDepth 32000

/-- A finite check that the larger table preserves every previously
    allowed rectangle. The offsets a and b both start at one. -/
def containsTable (P Q : ℕ) (A B : Exceptions) : Bool :=
  (List.range (P-1)).all fun i =>
    (List.range (Q-1)).all fun j =>
      let v := flags (bucket A (i+1) (j+1))
      (v &&& flags (bucket B (i+1) (j+1))) == v

lemma enlarge_bits {x y z : ℕ} (h : x &&& y = x) (e : y &&& z = y) : x &&& z = x := by
  calc
    x &&& z = (x &&& y) &&& z := congrArg (fun t => t &&& z) h.symm
    _ = x := by rw [Nat.and_assoc,e,h]

lemma enlarge_sparse {P Q m : ℕ} {A B : Exceptions}
    (sub : containsTable P Q A B = true) (h : sparse P Q m A = true) :
    sparse P Q m B = true := by
  simp only [containsTable,List.all_eq_true,beq_iff_eq] at sub
  simp only [sparse,checkRow,List.all_eq_true,Bool.or_eq_true,beq_iff_eq] at h ⊢
  intro i hi
  rcases h i hi with closed|step
  · exact .inl closed
  right
  intro j hj
  rcases step j hj with closed|rem
  · exact .inl closed
  exact .inr (enlarge_bits rem (sub i hi j hj))

theorem enlarge {p q prev : ℕ} {D E : List Vec} {x b r : Vec} {A B : Exceptions}
    (sub : containsTable D.length E.length A B = true)
    (h : Certified p q D E x b r A prev) :
    Certified p q D E x b r B prev := by
  obtain ⟨T,hT⟩ := h
  refine ⟨T,?_⟩
  induction T generalizing b prev with
  | leaf l =>
    rw [verify] at hT ⊢
    exact enlarge_sparse sub hT
  | split l _ _ _ _ ia ib ic id =>
    simp only [verify,Bool.and_eq_true] at hT ⊢
    exact ⟨⟨⟨ia hT.1.1.1,ib hT.1.1.2⟩,ic hT.1.2⟩,id hT.2⟩

def OtherFive (B : Exceptions) : Prop :=
  Certified 23 29 dirs23 dirs29 (0,1,3) (-1,0,0) (0,1,1) B 0 ∧
  Certified 23 29 dirs23 dirs29 (0,1,3) (0,1,0) (1,0,1) B 0 ∧
  Certified 23 29 dirs23 dirs29 (0,1,3) (0,-1,0) (1,0,1) B 0 ∧
  Certified 23 29 dirs23 dirs29 (0,1,3) (0,0,1) (1,1,0) B 0 ∧
  Certified 23 29 dirs23 dirs29 (0,1,3) (0,0,-1) (1,1,0) B 0

def Rest8 : Prop :=
  (∃ B, containsTable 24 30 sampleExceptions B = true ∧ OtherFive B ∧
    Residual set8 29 dirs23 dirs29 (0,1,3) B) ∧
  ∀ x ∈ book0.reps, x ≠ (0,1,3) → ∃ B,
    Six 23 29 dirs23 dirs29 x B ∧ Residual set8 29 dirs23 dirs29 x B

theorem restore (h : Rest8) : DataFor set8 23 29 dirs23 dirs29 := by
  intro x hx
  by_cases e : x = (0,1,3)
  · subst x
    obtain ⟨B,sub,five,res⟩ := h.1
    exact ⟨B,⟨enlarge sub Face8.complete,five⟩,res⟩
  · exact h.2 x hx e

theorem remaining
    (h1 : DataFor set1 17 19 dirs17 dirs19)
    (h2 : DataFor set2 17 23 dirs17 dirs23)
    (h3 : DataFor set3 17 29 dirs17 dirs29)
    (h5 : DataFor set5 19 23 dirs19 dirs23)
    (h6 : DataFor set6 19 29 dirs19 dirs29)
    (h8 : Rest8) :
    ∀ n : ℕ, ∃ w x y z : ℤ, w^2+x^2+y^2+z^2 = (n : ℤ) ∧
      0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ ∃ m : ℕ, w+x+2*y-4*z = 2*(m : ℤ)^3 :=
  conditional h1 h2 h3 h5 h6 (restore h8)

#print axioms enlarge
#print axioms restore
#print axioms remaining
#check remaining
end Sun273568.Quad

