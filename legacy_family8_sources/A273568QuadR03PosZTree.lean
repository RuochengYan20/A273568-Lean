import A273568QuadR03PosZBlock0
import A273568QuadR03PosZBlock1
import A273568QuadR03PosZBlock2
import A273568QuadR03PosZBlock3
import A273568QuadR03PosZBlock4
import A273568QuadR03PosZBlock5
import A273568QuadR03PosZBlock6
import A273568QuadR03PosZBlock7
namespace Sun273568.Quad.Face8R03PosZ
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done2 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,3,4) (1,1,0) R03PosZExceptions m1 :=
  terminal (B:=R03PosZExceptions) (prev:=m1) (post:=m2) (b:=(3,3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells2) eq2 sparse2
theorem done3 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,1,4) (1,1,0) R03PosZExceptions m1 :=
  terminal (B:=R03PosZExceptions) (prev:=m1) (post:=m3) (b:=(3,1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells3) eq3 sparse3
theorem done5 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,7,8) (1,1,0) R03PosZExceptions m4 :=
  terminal (B:=R03PosZExceptions) (prev:=m4) (post:=m5) (b:=(3,7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells5) eq5 sparse5
theorem done6 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,5,8) (1,1,0) R03PosZExceptions m4 :=
  terminal (B:=R03PosZExceptions) (prev:=m4) (post:=m6) (b:=(3,5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells6) eq6 sparse6
theorem done7 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,7,8) (1,1,0) R03PosZExceptions m4 :=
  terminal (B:=R03PosZExceptions) (prev:=m4) (post:=m7) (b:=(1,7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells7) eq7 sparse7
theorem done8 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,5,8) (1,1,0) R03PosZExceptions m4 :=
  terminal (B:=R03PosZExceptions) (prev:=m4) (post:=m8) (b:=(1,5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells8) eq8 sparse8
theorem done4 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,3,4) (1,1,0) R03PosZExceptions m1 :=
  branch (B:=R03PosZExceptions) (prev:=m1) (post:=m4) (b:=(1,3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells4) eq4 done5 done6 done7 done8
theorem done10 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,3,8) (1,1,0) R03PosZExceptions m9 :=
  terminal (B:=R03PosZExceptions) (prev:=m9) (post:=m10) (b:=(3,3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,1,8) (1,1,0) R03PosZExceptions m9 :=
  terminal (B:=R03PosZExceptions) (prev:=m9) (post:=m11) (b:=(3,1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells11) eq11 sparse11
theorem done12 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,3,8) (1,1,0) R03PosZExceptions m9 :=
  terminal (B:=R03PosZExceptions) (prev:=m9) (post:=m12) (b:=(1,3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells12) eq12 sparse12
theorem done13 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,1,8) (1,1,0) R03PosZExceptions m9 :=
  terminal (B:=R03PosZExceptions) (prev:=m9) (post:=m13) (b:=(1,1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells13) eq13 sparse13
theorem done9 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,1,4) (1,1,0) R03PosZExceptions m1 :=
  branch (B:=R03PosZExceptions) (prev:=m1) (post:=m9) (b:=(1,1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells9) eq9 done10 done11 done12 done13
theorem done1 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,1,2) (1,1,0) R03PosZExceptions m0 :=
  branch (B:=R03PosZExceptions) (prev:=m0) (post:=m1) (b:=(1,1,2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=((cells1c0 ++ cells1c370) ++ cells1c740)) eq1 done2 done3 done4 done9
theorem done15 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,-1,4) (1,1,0) R03PosZExceptions m14 :=
  terminal (B:=R03PosZExceptions) (prev:=m14) (post:=m15) (b:=(3,-1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells15) eq15 sparse15
theorem done16 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,-3,4) (1,1,0) R03PosZExceptions m14 :=
  terminal (B:=R03PosZExceptions) (prev:=m14) (post:=m16) (b:=(3,-3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells16) eq16 sparse16
theorem done18 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,-1,8) (1,1,0) R03PosZExceptions m17 :=
  terminal (B:=R03PosZExceptions) (prev:=m17) (post:=m18) (b:=(3,-1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,-3,8) (1,1,0) R03PosZExceptions m17 :=
  terminal (B:=R03PosZExceptions) (prev:=m17) (post:=m19) (b:=(3,-3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells19) eq19 sparse19
theorem done20 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,-1,8) (1,1,0) R03PosZExceptions m17 :=
  terminal (B:=R03PosZExceptions) (prev:=m17) (post:=m20) (b:=(1,-1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells20) eq20 sparse20
theorem done21 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,-3,8) (1,1,0) R03PosZExceptions m17 :=
  terminal (B:=R03PosZExceptions) (prev:=m17) (post:=m21) (b:=(1,-3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells21) eq21 sparse21
theorem done17 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,-1,4) (1,1,0) R03PosZExceptions m14 :=
  branch (B:=R03PosZExceptions) (prev:=m14) (post:=m17) (b:=(1,-1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells17) eq17 done18 done19 done20 done21
theorem done23 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,-5,8) (1,1,0) R03PosZExceptions m22 :=
  terminal (B:=R03PosZExceptions) (prev:=m22) (post:=m23) (b:=(3,-5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells23) eq23 sparse23
theorem done24 : Certified 23 29 dirs23 dirs29 (1,2,4) (3,-7,8) (1,1,0) R03PosZExceptions m22 :=
  terminal (B:=R03PosZExceptions) (prev:=m22) (post:=m24) (b:=(3,-7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells24) eq24 sparse24
theorem done25 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,-5,8) (1,1,0) R03PosZExceptions m22 :=
  terminal (B:=R03PosZExceptions) (prev:=m22) (post:=m25) (b:=(1,-5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells25) eq25 sparse25
theorem done26 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,-7,8) (1,1,0) R03PosZExceptions m22 :=
  terminal (B:=R03PosZExceptions) (prev:=m22) (post:=m26) (b:=(1,-7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells26) eq26 sparse26
theorem done22 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,-3,4) (1,1,0) R03PosZExceptions m14 :=
  branch (B:=R03PosZExceptions) (prev:=m14) (post:=m22) (b:=(1,-3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells22) eq22 done23 done24 done25 done26
theorem done14 : Certified 23 29 dirs23 dirs29 (1,2,4) (1,-1,2) (1,1,0) R03PosZExceptions m0 :=
  branch (B:=R03PosZExceptions) (prev:=m0) (post:=m14) (b:=(1,-1,2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells14) eq14 done15 done16 done17 done22
theorem done27 : Certified 23 29 dirs23 dirs29 (1,2,4) (-1,1,2) (1,1,0) R03PosZExceptions m0 :=
  terminal (B:=R03PosZExceptions) (prev:=m0) (post:=m27) (b:=(-1,1,2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells27) eq27 sparse27
theorem done30 : Certified 23 29 dirs23 dirs29 (1,2,4) (-1,-1,8) (1,1,0) R03PosZExceptions m29 :=
  terminal (B:=R03PosZExceptions) (prev:=m29) (post:=m30) (b:=(-1,-1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells30) eq30 sparse30
theorem done31 : Certified 23 29 dirs23 dirs29 (1,2,4) (-1,-3,8) (1,1,0) R03PosZExceptions m29 :=
  terminal (B:=R03PosZExceptions) (prev:=m29) (post:=m31) (b:=(-1,-3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells31) eq31 sparse31
theorem done32 : Certified 23 29 dirs23 dirs29 (1,2,4) (-3,-1,8) (1,1,0) R03PosZExceptions m29 :=
  terminal (B:=R03PosZExceptions) (prev:=m29) (post:=m32) (b:=(-3,-1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells32) eq32 sparse32
theorem done33 : Certified 23 29 dirs23 dirs29 (1,2,4) (-3,-3,8) (1,1,0) R03PosZExceptions m29 :=
  terminal (B:=R03PosZExceptions) (prev:=m29) (post:=m33) (b:=(-3,-3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells33) eq33 sparse33
theorem done29 : Certified 23 29 dirs23 dirs29 (1,2,4) (-1,-1,4) (1,1,0) R03PosZExceptions m28 :=
  branch (B:=R03PosZExceptions) (prev:=m28) (post:=m29) (b:=(-1,-1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells29) eq29 done30 done31 done32 done33
theorem done35 : Certified 23 29 dirs23 dirs29 (1,2,4) (-1,-5,8) (1,1,0) R03PosZExceptions m34 :=
  terminal (B:=R03PosZExceptions) (prev:=m34) (post:=m35) (b:=(-1,-5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells35) eq35 sparse35
theorem done36 : Certified 23 29 dirs23 dirs29 (1,2,4) (-1,-7,8) (1,1,0) R03PosZExceptions m34 :=
  terminal (B:=R03PosZExceptions) (prev:=m34) (post:=m36) (b:=(-1,-7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells36) eq36 sparse36
theorem done37 : Certified 23 29 dirs23 dirs29 (1,2,4) (-3,-5,8) (1,1,0) R03PosZExceptions m34 :=
  terminal (B:=R03PosZExceptions) (prev:=m34) (post:=m37) (b:=(-3,-5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells37) eq37 sparse37
theorem done38 : Certified 23 29 dirs23 dirs29 (1,2,4) (-3,-7,8) (1,1,0) R03PosZExceptions m34 :=
  terminal (B:=R03PosZExceptions) (prev:=m34) (post:=m38) (b:=(-3,-7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells38) eq38 sparse38
theorem done34 : Certified 23 29 dirs23 dirs29 (1,2,4) (-1,-3,4) (1,1,0) R03PosZExceptions m28 :=
  branch (B:=R03PosZExceptions) (prev:=m28) (post:=m34) (b:=(-1,-3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells34) eq34 done35 done36 done37 done38
theorem done39 : Certified 23 29 dirs23 dirs29 (1,2,4) (-3,-1,4) (1,1,0) R03PosZExceptions m28 :=
  terminal (B:=R03PosZExceptions) (prev:=m28) (post:=m39) (b:=(-3,-1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells39) eq39 sparse39
theorem done40 : Certified 23 29 dirs23 dirs29 (1,2,4) (-3,-3,4) (1,1,0) R03PosZExceptions m28 :=
  terminal (B:=R03PosZExceptions) (prev:=m28) (post:=m40) (b:=(-3,-3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells40) eq40 sparse40
theorem done28 : Certified 23 29 dirs23 dirs29 (1,2,4) (-1,-1,2) (1,1,0) R03PosZExceptions m0 :=
  branch (B:=R03PosZExceptions) (prev:=m0) (post:=m28) (b:=(-1,-1,2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=((cells28c0 ++ cells28c370) ++ cells28c740)) eq28 done29 done34 done39 done40
theorem done0 : Certified 23 29 dirs23 dirs29 (1,2,4) (0,0,1) (1,1,0) R03PosZExceptions 0 :=
  branch (B:=R03PosZExceptions) (prev:=0) (post:=m0) (b:=(0,0,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(1,2,4)) (r:=(1,1,0)) (vs:=cells0) eq0 done1 done14 done27 done28
theorem complete : Certified 23 29 dirs23 dirs29 (1,2,4) (0,0,1) (1,1,0) R03PosZExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8R03PosZ
