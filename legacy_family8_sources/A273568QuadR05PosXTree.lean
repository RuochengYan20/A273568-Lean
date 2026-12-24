import A273568QuadR05PosXBlock0
import A273568QuadR05PosXBlock1
import A273568QuadR05PosXBlock2
import A273568QuadR05PosXBlock3
namespace Sun273568.Quad.Face8R05PosX
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done1 : Certified 23 29 dirs23 dirs29 (2,5,5) (2,1,1) (0,1,1) R05PosXExceptions m0 :=
  terminal (B:=R05PosXExceptions) (prev:=m0) (post:=m1) (b:=(2,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells1) eq1 sparse1
theorem done4 : Certified 23 29 dirs23 dirs29 (2,5,5) (8,-1,-1) (0,1,1) R05PosXExceptions m3 :=
  terminal (B:=R05PosXExceptions) (prev:=m3) (post:=m4) (b:=(8,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells4) eq4 sparse4
theorem done5 : Certified 23 29 dirs23 dirs29 (2,5,5) (8,-3,-3) (0,1,1) R05PosXExceptions m3 :=
  terminal (B:=R05PosXExceptions) (prev:=m3) (post:=m5) (b:=(8,-3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells5) eq5 sparse5
theorem done6 : Certified 23 29 dirs23 dirs29 (2,5,5) (8,-1,-3) (0,1,1) R05PosXExceptions m3 :=
  terminal (B:=R05PosXExceptions) (prev:=m3) (post:=m6) (b:=(8,-1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells6) eq6 sparse6
theorem done7 : Certified 23 29 dirs23 dirs29 (2,5,5) (8,-3,-1) (0,1,1) R05PosXExceptions m3 :=
  terminal (B:=R05PosXExceptions) (prev:=m3) (post:=m7) (b:=(8,-3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells7) eq7 sparse7
theorem done3 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,-1,-1) (0,1,1) R05PosXExceptions m2 :=
  branch (B:=R05PosXExceptions) (prev:=m2) (post:=m3) (b:=(4,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells3) eq3 done4 done5 done6 done7
theorem done9 : Certified 23 29 dirs23 dirs29 (2,5,5) (8,-5,-5) (0,1,1) R05PosXExceptions m8 :=
  terminal (B:=R05PosXExceptions) (prev:=m8) (post:=m9) (b:=(8,-5,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells9) eq9 sparse9
theorem done10 : Certified 23 29 dirs23 dirs29 (2,5,5) (8,-7,-7) (0,1,1) R05PosXExceptions m8 :=
  terminal (B:=R05PosXExceptions) (prev:=m8) (post:=m10) (b:=(8,-7,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (2,5,5) (8,-5,-7) (0,1,1) R05PosXExceptions m8 :=
  terminal (B:=R05PosXExceptions) (prev:=m8) (post:=m11) (b:=(8,-5,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells11) eq11 sparse11
theorem done12 : Certified 23 29 dirs23 dirs29 (2,5,5) (8,-7,-5) (0,1,1) R05PosXExceptions m8 :=
  terminal (B:=R05PosXExceptions) (prev:=m8) (post:=m12) (b:=(8,-7,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells12) eq12 sparse12
theorem done8 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,-3,-3) (0,1,1) R05PosXExceptions m2 :=
  branch (B:=R05PosXExceptions) (prev:=m2) (post:=m8) (b:=(4,-3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells8) eq8 done9 done10 done11 done12
theorem done13 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,-1,-3) (0,1,1) R05PosXExceptions m2 :=
  terminal (B:=R05PosXExceptions) (prev:=m2) (post:=m13) (b:=(4,-1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells13) eq13 sparse13
theorem done14 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,-3,-1) (0,1,1) R05PosXExceptions m2 :=
  terminal (B:=R05PosXExceptions) (prev:=m2) (post:=m14) (b:=(4,-3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells14) eq14 sparse14
theorem done2 : Certified 23 29 dirs23 dirs29 (2,5,5) (2,-1,-1) (0,1,1) R05PosXExceptions m0 :=
  branch (B:=R05PosXExceptions) (prev:=m0) (post:=m2) (b:=(2,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=((cells2c0 ++ cells2c370) ++ cells2c740)) eq2 done3 done8 done13 done14
theorem done16 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,3,-1) (0,1,1) R05PosXExceptions m15 :=
  terminal (B:=R05PosXExceptions) (prev:=m15) (post:=m16) (b:=(4,3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells16) eq16 sparse16
theorem done17 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,1,-3) (0,1,1) R05PosXExceptions m15 :=
  terminal (B:=R05PosXExceptions) (prev:=m15) (post:=m17) (b:=(4,1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells17) eq17 sparse17
theorem done18 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,3,-3) (0,1,1) R05PosXExceptions m15 :=
  terminal (B:=R05PosXExceptions) (prev:=m15) (post:=m18) (b:=(4,3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,1,-1) (0,1,1) R05PosXExceptions m15 :=
  terminal (B:=R05PosXExceptions) (prev:=m15) (post:=m19) (b:=(4,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells19) eq19 sparse19
theorem done15 : Certified 23 29 dirs23 dirs29 (2,5,5) (2,1,-1) (0,1,1) R05PosXExceptions m0 :=
  branch (B:=R05PosXExceptions) (prev:=m0) (post:=m15) (b:=(2,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=((cells15c0 ++ cells15c370) ++ cells15c740)) eq15 done16 done17 done18 done19
theorem done21 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,-1,3) (0,1,1) R05PosXExceptions m20 :=
  terminal (B:=R05PosXExceptions) (prev:=m20) (post:=m21) (b:=(4,-1,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells21) eq21 sparse21
theorem done22 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,-3,1) (0,1,1) R05PosXExceptions m20 :=
  terminal (B:=R05PosXExceptions) (prev:=m20) (post:=m22) (b:=(4,-3,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells22) eq22 sparse22
theorem done23 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,-1,1) (0,1,1) R05PosXExceptions m20 :=
  terminal (B:=R05PosXExceptions) (prev:=m20) (post:=m23) (b:=(4,-1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells23) eq23 sparse23
theorem done24 : Certified 23 29 dirs23 dirs29 (2,5,5) (4,-3,3) (0,1,1) R05PosXExceptions m20 :=
  terminal (B:=R05PosXExceptions) (prev:=m20) (post:=m24) (b:=(4,-3,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells24) eq24 sparse24
theorem done20 : Certified 23 29 dirs23 dirs29 (2,5,5) (2,-1,1) (0,1,1) R05PosXExceptions m0 :=
  branch (B:=R05PosXExceptions) (prev:=m0) (post:=m20) (b:=(2,-1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=((cells20c0 ++ cells20c370) ++ cells20c740)) eq20 done21 done22 done23 done24
theorem done0 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,0,0) (0,1,1) R05PosXExceptions 0 :=
  branch (B:=R05PosXExceptions) (prev:=0) (post:=m0) (b:=(1,0,0)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(0,1,1)) (vs:=cells0) eq0 done1 done2 done15 done20
theorem complete : Certified 23 29 dirs23 dirs29 (2,5,5) (1,0,0) (0,1,1) R05PosXExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8R05PosX
