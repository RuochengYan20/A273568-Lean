import A273568QuadPrune
import A273568Field17
import A273568Field29
import A273568QuadGeo3R00PosX
import A273568QuadGeo3R00NegX
import A273568QuadGeo3R00PosY
import A273568QuadGeo3R00NegY
import A273568QuadGeo3R00PosZ
import A273568QuadGeo3R00NegZ
import A273568QuadGeo3R01PosX
import A273568QuadGeo3R01NegX
import A273568QuadGeo3R01PosY
import A273568QuadGeo3R01NegY
import A273568QuadGeo3R01PosZ
import A273568QuadGeo3R01NegZ
import A273568QuadGeo3R02PosX
import A273568QuadGeo3R02NegX
import A273568QuadGeo3R02PosY
import A273568QuadGeo3R02NegY
import A273568QuadGeo3R02PosZ
import A273568QuadGeo3R02NegZ
import A273568QuadGeo3R03PosX
import A273568QuadGeo3R03NegX
import A273568QuadGeo3R03PosY
import A273568QuadGeo3R03NegY
import A273568QuadGeo3R03PosZ
import A273568QuadGeo3R03NegZ
import A273568QuadGeo3R04PosX
import A273568QuadGeo3R04NegX
import A273568QuadGeo3R04PosY
import A273568QuadGeo3R04NegY
import A273568QuadGeo3R04PosZ
import A273568QuadGeo3R04NegZ
import A273568QuadGeo3R05PosX
import A273568QuadGeo3R05NegX
import A273568QuadGeo3R05PosY
import A273568QuadGeo3R05NegY
import A273568QuadGeo3R05PosZ
import A273568QuadGeo3R05NegZ
import A273568QuadGeo3R06PosX
import A273568QuadGeo3R06NegX
import A273568QuadGeo3R06PosY
import A273568QuadGeo3R06NegY
import A273568QuadGeo3R06PosZ
import A273568QuadGeo3R06NegZ
import A273568QuadGeo3R07PosX
import A273568QuadGeo3R07NegX
import A273568QuadGeo3R07PosY
import A273568QuadGeo3R07NegY
import A273568QuadGeo3R07PosZ
import A273568QuadGeo3R07NegZ
import A273568QuadGeo3R08PosX
import A273568QuadGeo3R08NegX
import A273568QuadGeo3R08PosY
import A273568QuadGeo3R08NegY
import A273568QuadGeo3R08PosZ
import A273568QuadGeo3R08NegZ
import A273568QuadGeo3R09PosX
import A273568QuadGeo3R09NegX
import A273568QuadGeo3R09PosY
import A273568QuadGeo3R09NegY
import A273568QuadGeo3R09PosZ
import A273568QuadGeo3R09NegZ
import A273568QuadGeo3R10PosX
import A273568QuadGeo3R10NegX
import A273568QuadGeo3R10PosY
import A273568QuadGeo3R10NegY
import A273568QuadGeo3R10PosZ
import A273568QuadGeo3R10NegZ
import A273568QuadGeo3R11PosX
import A273568QuadGeo3R11NegX
import A273568QuadGeo3R11PosY
import A273568QuadGeo3R11NegY
import A273568QuadGeo3R11PosZ
import A273568QuadGeo3R11NegZ

namespace Sun273568.Quad
open Geo Mark OddGrid Sun273568.Field

def exception3 (x : Vec) : Exceptions :=
  if x = (0,1,3) then Sun273568.Quad.Geo3.R00.union else
  if x = (0,4,4) then Sun273568.Quad.Geo3.R01.union else
  if x = (1,0,3) then Sun273568.Quad.Geo3.R02.union else
  if x = (1,2,4) then Sun273568.Quad.Geo3.R03.union else
  if x = (2,1,4) then Sun273568.Quad.Geo3.R04.union else
  if x = (2,5,5) then Sun273568.Quad.Geo3.R05.union else
  if x = (3,0,1) then Sun273568.Quad.Geo3.R06.union else
  if x = (3,3,5) then Sun273568.Quad.Geo3.R07.union else
  if x = (4,0,4) then Sun273568.Quad.Geo3.R08.union else
  if x = (4,1,2) then Sun273568.Quad.Geo3.R09.union else
  if x = (5,2,5) then Sun273568.Quad.Geo3.R10.union else
  if x = (5,3,3) then Sun273568.Quad.Geo3.R11.union else
  []

theorem faces3 (x : Vec) (hx : x ∈ book0.reps) : Six 17 29 dirs17 dirs29 x (exception3 x) := by
  change x ∈ [(0,1,3),(0,4,4),(1,0,3),(1,2,4),(2,1,4),(2,5,5),(3,0,1),(3,3,5),(4,0,4),(4,1,2),(5,2,5),(5,3,3)] at hx
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  unfold Six
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R00.PosX.complete, Sun273568.Quad.Geo3.R00.NegX.complete, Sun273568.Quad.Geo3.R00.PosY.complete, Sun273568.Quad.Geo3.R00.NegY.complete, Sun273568.Quad.Geo3.R00.PosZ.complete, Sun273568.Quad.Geo3.R00.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R01.PosX.complete, Sun273568.Quad.Geo3.R01.NegX.complete, Sun273568.Quad.Geo3.R01.PosY.complete, Sun273568.Quad.Geo3.R01.NegY.complete, Sun273568.Quad.Geo3.R01.PosZ.complete, Sun273568.Quad.Geo3.R01.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R02.PosX.complete, Sun273568.Quad.Geo3.R02.NegX.complete, Sun273568.Quad.Geo3.R02.PosY.complete, Sun273568.Quad.Geo3.R02.NegY.complete, Sun273568.Quad.Geo3.R02.PosZ.complete, Sun273568.Quad.Geo3.R02.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R03.PosX.complete, Sun273568.Quad.Geo3.R03.NegX.complete, Sun273568.Quad.Geo3.R03.PosY.complete, Sun273568.Quad.Geo3.R03.NegY.complete, Sun273568.Quad.Geo3.R03.PosZ.complete, Sun273568.Quad.Geo3.R03.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R04.PosX.complete, Sun273568.Quad.Geo3.R04.NegX.complete, Sun273568.Quad.Geo3.R04.PosY.complete, Sun273568.Quad.Geo3.R04.NegY.complete, Sun273568.Quad.Geo3.R04.PosZ.complete, Sun273568.Quad.Geo3.R04.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R05.PosX.complete, Sun273568.Quad.Geo3.R05.NegX.complete, Sun273568.Quad.Geo3.R05.PosY.complete, Sun273568.Quad.Geo3.R05.NegY.complete, Sun273568.Quad.Geo3.R05.PosZ.complete, Sun273568.Quad.Geo3.R05.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R06.PosX.complete, Sun273568.Quad.Geo3.R06.NegX.complete, Sun273568.Quad.Geo3.R06.PosY.complete, Sun273568.Quad.Geo3.R06.NegY.complete, Sun273568.Quad.Geo3.R06.PosZ.complete, Sun273568.Quad.Geo3.R06.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R07.PosX.complete, Sun273568.Quad.Geo3.R07.NegX.complete, Sun273568.Quad.Geo3.R07.PosY.complete, Sun273568.Quad.Geo3.R07.NegY.complete, Sun273568.Quad.Geo3.R07.PosZ.complete, Sun273568.Quad.Geo3.R07.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R08.PosX.complete, Sun273568.Quad.Geo3.R08.NegX.complete, Sun273568.Quad.Geo3.R08.PosY.complete, Sun273568.Quad.Geo3.R08.NegY.complete, Sun273568.Quad.Geo3.R08.PosZ.complete, Sun273568.Quad.Geo3.R08.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R09.PosX.complete, Sun273568.Quad.Geo3.R09.NegX.complete, Sun273568.Quad.Geo3.R09.PosY.complete, Sun273568.Quad.Geo3.R09.NegY.complete, Sun273568.Quad.Geo3.R09.PosZ.complete, Sun273568.Quad.Geo3.R09.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R10.PosX.complete, Sun273568.Quad.Geo3.R10.NegX.complete, Sun273568.Quad.Geo3.R10.PosY.complete, Sun273568.Quad.Geo3.R10.NegY.complete, Sun273568.Quad.Geo3.R10.PosZ.complete, Sun273568.Quad.Geo3.R10.NegZ.complete⟩
  · simp [exception3]; exact ⟨Sun273568.Quad.Geo3.R11.PosX.complete, Sun273568.Quad.Geo3.R11.NegX.complete, Sun273568.Quad.Geo3.R11.PosY.complete, Sun273568.Quad.Geo3.R11.NegY.complete, Sun273568.Quad.Geo3.R11.PosZ.complete, Sun273568.Quad.Geo3.R11.NegZ.complete⟩

#print axioms faces3
end Sun273568.Quad
