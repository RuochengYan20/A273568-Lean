import A273568Audit
import A273568WalkProof

namespace Sun273568.Walk
open Sun273568.D

/-- Remaining odd geometric search. Under failure of the lift, realize
    an arc of the checked graph and preserve realization on local moves. -/
def FailedLiftEntry : Prop :=
  ∀ (n m N : ℕ) (v : Vec), 36000000 < n → n%2 = 1 →
    1 ≤ m → m ≤ 45 → m%11 ≠ 0 → Pattern (Root n m) →
    131205 < N → (8*(2*(m : ℤ)^3))^2 ≤ (N : ℤ) →
    (2*(m : ℤ)^3)^2 + N = 22*(n : ℤ) → Start N v →
    ¬ Fits N m → ∃ g ∈ catalog, Enter N g

theorem local_graph (cover : FailedLiftEntry) : LocalGraph := by
  intro n m N v hn hodd h1 h2 h3 hp hN hb he hv
  by_cases h : Fits N m
  · exact .inl h
  obtain ⟨g,hg,hentry⟩ := cover n m N v hn hodd h1 h2 h3 hp hN hb he hv h
  exact .inr (trap N g hg hentry)

theorem conditional (even : EvenOne) (cover : FailedLiftEntry) :
    ∀ n : ℕ, ∃ w x y z : ℤ, w^2+x^2+y^2+z^2 = (n : ℤ) ∧
      0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ ∃ m : ℕ, w+x+2*y-4*z = 2*(m : ℤ)^3 :=
  Sun273568.remaining even (local_graph cover)

end Sun273568.Walk

#print axioms Sun273568.Walk.checked_all
#print axioms Sun273568.Walk.trap
#print axioms Sun273568.Walk.bound
#print axioms Sun273568.Walk.local_graph
#print axioms Sun273568.Walk.conditional
#check Sun273568.Walk.bound
#check Sun273568.Walk.conditional