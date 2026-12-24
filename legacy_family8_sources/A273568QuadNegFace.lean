import A273568QuadNegTree
import A273568QuadSparseProof
namespace Sun273568.Quad
open Sun273568.Field
set_option maxHeartbeats 4000000
theorem neg_x_face {i j : ℕ} {d f e g z : Vec}
    (hi : i < 4) (hj : j < 6)
    (hd : d ∈ dirs23) (hf : f ∈ dirs23) (he : e ∈ dirs29) (hg : g ∈ dirs29)
    (ho : dirs23.idxOf d < dirs23.idxOf f) (ho' : dirs29.idxOf e < dirs29.idxOf g)
    (h₁ : Panels.Meets 3 dirs3 z i) (h₂ : Panels.Meets 5 dirs5 z j)
    (h₃ : ∀ a ∈ [d,f], (23:ℤ) ∣ dot a z) (h₄ : ∀ a ∈ [e,g], (29:ℤ) ∣ dot a z)
    (ok : raw dirs23 dirs29 i j d e ∉ bucket negXExceptions
      (dirs23.idxOf f - dirs23.idxOf d) (dirs29.idxOf g - dirs29.idxOf e)) :
    OddGrid.Tiling 8 10005 (0,1,3) z (0,1,1) (-1,0,0) := by
  have cp : IsCoprime 15 (23:ℤ) := ⟨-3,2,by decide⟩
  have cq : IsCoprime (15*(23:ℤ)) (29:ℤ) := ⟨-10,119,by decide⟩
  obtain ⟨T, checked⟩ := Face8NegX.complete
  exact verify_sound (p:=23) (q:=29) cp cq hi hj (by decide : dirs29.length ≤ 32)
    hd hf he hg ho ho' h₁ h₂ h₃ h₄ (by simp) checked ok

#print axioms neg_x_face
#check neg_x_face
end Sun273568.Quad
