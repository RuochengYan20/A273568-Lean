import A273568QuadR11PosXBlock0
import A273568QuadR11PosXBlock1
import A273568QuadR11PosXBlock2
import A273568QuadR11PosXBlock3
import A273568QuadR11PosXBlock4
namespace Sun273568.Quad.Face8R11PosX
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done3 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,7,7) (0,1,1) R11PosXExceptions m2 :=
  terminal (B:=R11PosXExceptions) (prev:=m2) (post:=m3) (b:=(8,7,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells3) eq3 sparse3
theorem done4 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,5,5) (0,1,1) R11PosXExceptions m2 :=
  terminal (B:=R11PosXExceptions) (prev:=m2) (post:=m4) (b:=(8,5,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells4) eq4 sparse4
theorem done5 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,7,5) (0,1,1) R11PosXExceptions m2 :=
  terminal (B:=R11PosXExceptions) (prev:=m2) (post:=m5) (b:=(8,7,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells5) eq5 sparse5
theorem done6 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,5,7) (0,1,1) R11PosXExceptions m2 :=
  terminal (B:=R11PosXExceptions) (prev:=m2) (post:=m6) (b:=(8,5,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells6) eq6 sparse6
theorem done2 : Certified 23 29 dirs23 dirs29 (5,3,3) (4,3,3) (0,1,1) R11PosXExceptions m1 :=
  branch (B:=R11PosXExceptions) (prev:=m1) (post:=m2) (b:=(4,3,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells2) eq2 done3 done4 done5 done6
theorem done8 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,3,3) (0,1,1) R11PosXExceptions m7 :=
  terminal (B:=R11PosXExceptions) (prev:=m7) (post:=m8) (b:=(8,3,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells8) eq8 sparse8
theorem done9 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,1,1) (0,1,1) R11PosXExceptions m7 :=
  terminal (B:=R11PosXExceptions) (prev:=m7) (post:=m9) (b:=(8,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells9) eq9 sparse9
theorem done10 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,3,1) (0,1,1) R11PosXExceptions m7 :=
  terminal (B:=R11PosXExceptions) (prev:=m7) (post:=m10) (b:=(8,3,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,1,3) (0,1,1) R11PosXExceptions m7 :=
  terminal (B:=R11PosXExceptions) (prev:=m7) (post:=m11) (b:=(8,1,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells11) eq11 sparse11
theorem done7 : Certified 23 29 dirs23 dirs29 (5,3,3) (4,1,1) (0,1,1) R11PosXExceptions m1 :=
  branch (B:=R11PosXExceptions) (prev:=m1) (post:=m7) (b:=(4,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells7) eq7 done8 done9 done10 done11
theorem done13 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,7,3) (0,1,1) R11PosXExceptions m12 :=
  terminal (B:=R11PosXExceptions) (prev:=m12) (post:=m13) (b:=(8,7,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells13) eq13 sparse13
theorem done14 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,5,1) (0,1,1) R11PosXExceptions m12 :=
  terminal (B:=R11PosXExceptions) (prev:=m12) (post:=m14) (b:=(8,5,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells14) eq14 sparse14
theorem done15 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,7,1) (0,1,1) R11PosXExceptions m12 :=
  terminal (B:=R11PosXExceptions) (prev:=m12) (post:=m15) (b:=(8,7,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells15) eq15 sparse15
theorem done16 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,5,3) (0,1,1) R11PosXExceptions m12 :=
  terminal (B:=R11PosXExceptions) (prev:=m12) (post:=m16) (b:=(8,5,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells16) eq16 sparse16
theorem done12 : Certified 23 29 dirs23 dirs29 (5,3,3) (4,3,1) (0,1,1) R11PosXExceptions m1 :=
  branch (B:=R11PosXExceptions) (prev:=m1) (post:=m12) (b:=(4,3,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells12) eq12 done13 done14 done15 done16
theorem done18 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,3,7) (0,1,1) R11PosXExceptions m17 :=
  terminal (B:=R11PosXExceptions) (prev:=m17) (post:=m18) (b:=(8,3,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,1,5) (0,1,1) R11PosXExceptions m17 :=
  terminal (B:=R11PosXExceptions) (prev:=m17) (post:=m19) (b:=(8,1,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells19) eq19 sparse19
theorem done20 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,3,5) (0,1,1) R11PosXExceptions m17 :=
  terminal (B:=R11PosXExceptions) (prev:=m17) (post:=m20) (b:=(8,3,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells20) eq20 sparse20
theorem done21 : Certified 23 29 dirs23 dirs29 (5,3,3) (8,1,7) (0,1,1) R11PosXExceptions m17 :=
  terminal (B:=R11PosXExceptions) (prev:=m17) (post:=m21) (b:=(8,1,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells21) eq21 sparse21
theorem done17 : Certified 23 29 dirs23 dirs29 (5,3,3) (4,1,3) (0,1,1) R11PosXExceptions m1 :=
  branch (B:=R11PosXExceptions) (prev:=m1) (post:=m17) (b:=(4,1,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells17) eq17 done18 done19 done20 done21
theorem done1 : Certified 23 29 dirs23 dirs29 (5,3,3) (2,1,1) (0,1,1) R11PosXExceptions m0 :=
  branch (B:=R11PosXExceptions) (prev:=m0) (post:=m1) (b:=(2,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=((cells1c0 ++ cells1c370) ++ cells1c740)) eq1 done2 done7 done12 done17
theorem done23 : Certified 23 29 dirs23 dirs29 (5,3,3) (4,-1,-1) (0,1,1) R11PosXExceptions m22 :=
  terminal (B:=R11PosXExceptions) (prev:=m22) (post:=m23) (b:=(4,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells23) eq23 sparse23
theorem done24 : Certified 23 29 dirs23 dirs29 (5,3,3) (4,-3,-3) (0,1,1) R11PosXExceptions m22 :=
  terminal (B:=R11PosXExceptions) (prev:=m22) (post:=m24) (b:=(4,-3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells24) eq24 sparse24
theorem done25 : Certified 23 29 dirs23 dirs29 (5,3,3) (4,-1,-3) (0,1,1) R11PosXExceptions m22 :=
  terminal (B:=R11PosXExceptions) (prev:=m22) (post:=m25) (b:=(4,-1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells25) eq25 sparse25
theorem done26 : Certified 23 29 dirs23 dirs29 (5,3,3) (4,-3,-1) (0,1,1) R11PosXExceptions m22 :=
  terminal (B:=R11PosXExceptions) (prev:=m22) (post:=m26) (b:=(4,-3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells26) eq26 sparse26
theorem done22 : Certified 23 29 dirs23 dirs29 (5,3,3) (2,-1,-1) (0,1,1) R11PosXExceptions m0 :=
  branch (B:=R11PosXExceptions) (prev:=m0) (post:=m22) (b:=(2,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells22) eq22 done23 done24 done25 done26
theorem done27 : Certified 23 29 dirs23 dirs29 (5,3,3) (2,1,-1) (0,1,1) R11PosXExceptions m0 :=
  terminal (B:=R11PosXExceptions) (prev:=m0) (post:=m27) (b:=(2,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells27) eq27 sparse27
theorem done28 : Certified 23 29 dirs23 dirs29 (5,3,3) (2,-1,1) (0,1,1) R11PosXExceptions m0 :=
  terminal (B:=R11PosXExceptions) (prev:=m0) (post:=m28) (b:=(2,-1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells28) eq28 sparse28
theorem done0 : Certified 23 29 dirs23 dirs29 (5,3,3) (1,0,0) (0,1,1) R11PosXExceptions 0 :=
  branch (B:=R11PosXExceptions) (prev:=0) (post:=m0) (b:=(1,0,0)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,3,3)) (r:=(0,1,1)) (vs:=cells0) eq0 done1 done22 done27 done28
theorem complete : Certified 23 29 dirs23 dirs29 (5,3,3) (1,0,0) (0,1,1) R11PosXExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8R11PosX
