import A273568QuadR10NegZBlock0
import A273568QuadR10NegZBlock1
import A273568QuadR10NegZBlock2
import A273568QuadR10NegZBlock3
import A273568QuadR10NegZBlock4
import A273568QuadR10NegZBlock5
import A273568QuadR10NegZBlock6
import A273568QuadR10NegZBlock7
import A273568QuadR10NegZBlock8
import A273568QuadR10NegZBlock9
import A273568QuadR10NegZBlock10
import A273568QuadR10NegZBlock11
import A273568QuadR10NegZBlock12
import A273568QuadR10NegZBlock13
import A273568QuadR10NegZBlock14
import A273568QuadR10NegZBlock15
import A273568QuadR10NegZBlock16
namespace Sun273568.Quad.Face8R10NegZ
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done3 : Certified 23 29 dirs23 dirs29 (5,2,5) (7,7,-8) (1,1,0) R10NegZExceptions m2 :=
  terminal (B:=R10NegZExceptions) (prev:=m2) (post:=m3) (b:=(7,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells3) eq3 sparse3
theorem done4 : Certified 23 29 dirs23 dirs29 (5,2,5) (7,5,-8) (1,1,0) R10NegZExceptions m2 :=
  terminal (B:=R10NegZExceptions) (prev:=m2) (post:=m4) (b:=(7,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells4) eq4 sparse4
theorem done5 : Certified 23 29 dirs23 dirs29 (5,2,5) (5,7,-8) (1,1,0) R10NegZExceptions m2 :=
  terminal (B:=R10NegZExceptions) (prev:=m2) (post:=m5) (b:=(5,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells5) eq5 sparse5
theorem done6 : Certified 23 29 dirs23 dirs29 (5,2,5) (5,5,-8) (1,1,0) R10NegZExceptions m2 :=
  terminal (B:=R10NegZExceptions) (prev:=m2) (post:=m6) (b:=(5,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells6) eq6 sparse6
theorem done2 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,3,-4) (1,1,0) R10NegZExceptions m1 :=
  branch (B:=R10NegZExceptions) (prev:=m1) (post:=m2) (b:=(3,3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells2) eq2 done3 done4 done5 done6
theorem done8 : Certified 23 29 dirs23 dirs29 (5,2,5) (7,3,-8) (1,1,0) R10NegZExceptions m7 :=
  terminal (B:=R10NegZExceptions) (prev:=m7) (post:=m8) (b:=(7,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells8) eq8 sparse8
theorem done9 : Certified 23 29 dirs23 dirs29 (5,2,5) (7,1,-8) (1,1,0) R10NegZExceptions m7 :=
  terminal (B:=R10NegZExceptions) (prev:=m7) (post:=m9) (b:=(7,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells9) eq9 sparse9
theorem done10 : Certified 23 29 dirs23 dirs29 (5,2,5) (5,3,-8) (1,1,0) R10NegZExceptions m7 :=
  terminal (B:=R10NegZExceptions) (prev:=m7) (post:=m10) (b:=(5,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (5,2,5) (5,1,-8) (1,1,0) R10NegZExceptions m7 :=
  terminal (B:=R10NegZExceptions) (prev:=m7) (post:=m11) (b:=(5,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells11) eq11 sparse11
theorem done7 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,1,-4) (1,1,0) R10NegZExceptions m1 :=
  branch (B:=R10NegZExceptions) (prev:=m1) (post:=m7) (b:=(3,1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells7) eq7 done8 done9 done10 done11
theorem done13 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,7,-8) (1,1,0) R10NegZExceptions m12 :=
  terminal (B:=R10NegZExceptions) (prev:=m12) (post:=m13) (b:=(3,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells13) eq13 sparse13
theorem done14 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,5,-8) (1,1,0) R10NegZExceptions m12 :=
  terminal (B:=R10NegZExceptions) (prev:=m12) (post:=m14) (b:=(3,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells14) eq14 sparse14
theorem done15 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,7,-8) (1,1,0) R10NegZExceptions m12 :=
  terminal (B:=R10NegZExceptions) (prev:=m12) (post:=m15) (b:=(1,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells15) eq15 sparse15
theorem done16 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,5,-8) (1,1,0) R10NegZExceptions m12 :=
  terminal (B:=R10NegZExceptions) (prev:=m12) (post:=m16) (b:=(1,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells16) eq16 sparse16
theorem done12 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,3,-4) (1,1,0) R10NegZExceptions m1 :=
  branch (B:=R10NegZExceptions) (prev:=m1) (post:=m12) (b:=(1,3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells12) eq12 done13 done14 done15 done16
theorem done18 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,3,-8) (1,1,0) R10NegZExceptions m17 :=
  terminal (B:=R10NegZExceptions) (prev:=m17) (post:=m18) (b:=(3,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,1,-8) (1,1,0) R10NegZExceptions m17 :=
  terminal (B:=R10NegZExceptions) (prev:=m17) (post:=m19) (b:=(3,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells19) eq19 sparse19
theorem done20 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,3,-8) (1,1,0) R10NegZExceptions m17 :=
  terminal (B:=R10NegZExceptions) (prev:=m17) (post:=m20) (b:=(1,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells20) eq20 sparse20
theorem done21 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,1,-8) (1,1,0) R10NegZExceptions m17 :=
  terminal (B:=R10NegZExceptions) (prev:=m17) (post:=m21) (b:=(1,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells21) eq21 sparse21
theorem done17 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,1,-4) (1,1,0) R10NegZExceptions m1 :=
  branch (B:=R10NegZExceptions) (prev:=m1) (post:=m17) (b:=(1,1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells17) eq17 done18 done19 done20 done21
theorem done1 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,1,-2) (1,1,0) R10NegZExceptions m0 :=
  branch (B:=R10NegZExceptions) (prev:=m0) (post:=m1) (b:=(1,1,-2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=((cells1c0 ++ cells1c370) ++ cells1c740)) eq1 done2 done7 done12 done17
theorem done24 : Certified 23 29 dirs23 dirs29 (5,2,5) (7,-1,-8) (1,1,0) R10NegZExceptions m23 :=
  terminal (B:=R10NegZExceptions) (prev:=m23) (post:=m24) (b:=(7,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells24) eq24 sparse24
theorem done25 : Certified 23 29 dirs23 dirs29 (5,2,5) (7,-3,-8) (1,1,0) R10NegZExceptions m23 :=
  terminal (B:=R10NegZExceptions) (prev:=m23) (post:=m25) (b:=(7,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells25) eq25 sparse25
theorem done26 : Certified 23 29 dirs23 dirs29 (5,2,5) (5,-1,-8) (1,1,0) R10NegZExceptions m23 :=
  terminal (B:=R10NegZExceptions) (prev:=m23) (post:=m26) (b:=(5,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells26) eq26 sparse26
theorem done27 : Certified 23 29 dirs23 dirs29 (5,2,5) (5,-3,-8) (1,1,0) R10NegZExceptions m23 :=
  terminal (B:=R10NegZExceptions) (prev:=m23) (post:=m27) (b:=(5,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells27) eq27 sparse27
theorem done23 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,-1,-4) (1,1,0) R10NegZExceptions m22 :=
  branch (B:=R10NegZExceptions) (prev:=m22) (post:=m23) (b:=(3,-1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells23) eq23 done24 done25 done26 done27
theorem done29 : Certified 23 29 dirs23 dirs29 (5,2,5) (7,-5,-8) (1,1,0) R10NegZExceptions m28 :=
  terminal (B:=R10NegZExceptions) (prev:=m28) (post:=m29) (b:=(7,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells29) eq29 sparse29
theorem done30 : Certified 23 29 dirs23 dirs29 (5,2,5) (7,-7,-8) (1,1,0) R10NegZExceptions m28 :=
  terminal (B:=R10NegZExceptions) (prev:=m28) (post:=m30) (b:=(7,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells30) eq30 sparse30
theorem done31 : Certified 23 29 dirs23 dirs29 (5,2,5) (5,-5,-8) (1,1,0) R10NegZExceptions m28 :=
  terminal (B:=R10NegZExceptions) (prev:=m28) (post:=m31) (b:=(5,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells31) eq31 sparse31
theorem done32 : Certified 23 29 dirs23 dirs29 (5,2,5) (5,-7,-8) (1,1,0) R10NegZExceptions m28 :=
  terminal (B:=R10NegZExceptions) (prev:=m28) (post:=m32) (b:=(5,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells32) eq32 sparse32
theorem done28 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,-3,-4) (1,1,0) R10NegZExceptions m22 :=
  branch (B:=R10NegZExceptions) (prev:=m22) (post:=m28) (b:=(3,-3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells28) eq28 done29 done30 done31 done32
theorem done34 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,-1,-8) (1,1,0) R10NegZExceptions m33 :=
  terminal (B:=R10NegZExceptions) (prev:=m33) (post:=m34) (b:=(3,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells34) eq34 sparse34
theorem done35 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,-3,-8) (1,1,0) R10NegZExceptions m33 :=
  terminal (B:=R10NegZExceptions) (prev:=m33) (post:=m35) (b:=(3,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells35) eq35 sparse35
theorem done36 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,-1,-8) (1,1,0) R10NegZExceptions m33 :=
  terminal (B:=R10NegZExceptions) (prev:=m33) (post:=m36) (b:=(1,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells36) eq36 sparse36
theorem done37 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,-3,-8) (1,1,0) R10NegZExceptions m33 :=
  terminal (B:=R10NegZExceptions) (prev:=m33) (post:=m37) (b:=(1,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells37) eq37 sparse37
theorem done33 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,-1,-4) (1,1,0) R10NegZExceptions m22 :=
  branch (B:=R10NegZExceptions) (prev:=m22) (post:=m33) (b:=(1,-1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells33) eq33 done34 done35 done36 done37
theorem done39 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,-5,-8) (1,1,0) R10NegZExceptions m38 :=
  terminal (B:=R10NegZExceptions) (prev:=m38) (post:=m39) (b:=(3,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells39) eq39 sparse39
theorem done40 : Certified 23 29 dirs23 dirs29 (5,2,5) (3,-7,-8) (1,1,0) R10NegZExceptions m38 :=
  terminal (B:=R10NegZExceptions) (prev:=m38) (post:=m40) (b:=(3,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells40) eq40 sparse40
theorem done41 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,-5,-8) (1,1,0) R10NegZExceptions m38 :=
  terminal (B:=R10NegZExceptions) (prev:=m38) (post:=m41) (b:=(1,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells41) eq41 sparse41
theorem done42 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,-7,-8) (1,1,0) R10NegZExceptions m38 :=
  terminal (B:=R10NegZExceptions) (prev:=m38) (post:=m42) (b:=(1,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells42) eq42 sparse42
theorem done38 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,-3,-4) (1,1,0) R10NegZExceptions m22 :=
  branch (B:=R10NegZExceptions) (prev:=m22) (post:=m38) (b:=(1,-3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells38) eq38 done39 done40 done41 done42
theorem done22 : Certified 23 29 dirs23 dirs29 (5,2,5) (1,-1,-2) (1,1,0) R10NegZExceptions m0 :=
  branch (B:=R10NegZExceptions) (prev:=m0) (post:=m22) (b:=(1,-1,-2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=((cells22c0 ++ cells22c370) ++ cells22c740)) eq22 done23 done28 done33 done38
theorem done45 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,7,-8) (1,1,0) R10NegZExceptions m44 :=
  terminal (B:=R10NegZExceptions) (prev:=m44) (post:=m45) (b:=(-1,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells45) eq45 sparse45
theorem done46 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,5,-8) (1,1,0) R10NegZExceptions m44 :=
  terminal (B:=R10NegZExceptions) (prev:=m44) (post:=m46) (b:=(-1,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells46) eq46 sparse46
theorem done47 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,7,-8) (1,1,0) R10NegZExceptions m44 :=
  terminal (B:=R10NegZExceptions) (prev:=m44) (post:=m47) (b:=(-3,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells47) eq47 sparse47
theorem done48 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,5,-8) (1,1,0) R10NegZExceptions m44 :=
  terminal (B:=R10NegZExceptions) (prev:=m44) (post:=m48) (b:=(-3,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells48) eq48 sparse48
theorem done44 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,3,-4) (1,1,0) R10NegZExceptions m43 :=
  branch (B:=R10NegZExceptions) (prev:=m43) (post:=m44) (b:=(-1,3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells44) eq44 done45 done46 done47 done48
theorem done50 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,3,-8) (1,1,0) R10NegZExceptions m49 :=
  terminal (B:=R10NegZExceptions) (prev:=m49) (post:=m50) (b:=(-1,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells50) eq50 sparse50
theorem done51 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,1,-8) (1,1,0) R10NegZExceptions m49 :=
  terminal (B:=R10NegZExceptions) (prev:=m49) (post:=m51) (b:=(-1,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells51) eq51 sparse51
theorem done52 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,3,-8) (1,1,0) R10NegZExceptions m49 :=
  terminal (B:=R10NegZExceptions) (prev:=m49) (post:=m52) (b:=(-3,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells52) eq52 sparse52
theorem done53 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,1,-8) (1,1,0) R10NegZExceptions m49 :=
  terminal (B:=R10NegZExceptions) (prev:=m49) (post:=m53) (b:=(-3,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells53) eq53 sparse53
theorem done49 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,1,-4) (1,1,0) R10NegZExceptions m43 :=
  branch (B:=R10NegZExceptions) (prev:=m43) (post:=m49) (b:=(-1,1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells49) eq49 done50 done51 done52 done53
theorem done55 : Certified 23 29 dirs23 dirs29 (5,2,5) (-5,7,-8) (1,1,0) R10NegZExceptions m54 :=
  terminal (B:=R10NegZExceptions) (prev:=m54) (post:=m55) (b:=(-5,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells55) eq55 sparse55
theorem done56 : Certified 23 29 dirs23 dirs29 (5,2,5) (-5,5,-8) (1,1,0) R10NegZExceptions m54 :=
  terminal (B:=R10NegZExceptions) (prev:=m54) (post:=m56) (b:=(-5,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells56) eq56 sparse56
theorem done57 : Certified 23 29 dirs23 dirs29 (5,2,5) (-7,7,-8) (1,1,0) R10NegZExceptions m54 :=
  terminal (B:=R10NegZExceptions) (prev:=m54) (post:=m57) (b:=(-7,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells57) eq57 sparse57
theorem done58 : Certified 23 29 dirs23 dirs29 (5,2,5) (-7,5,-8) (1,1,0) R10NegZExceptions m54 :=
  terminal (B:=R10NegZExceptions) (prev:=m54) (post:=m58) (b:=(-7,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells58) eq58 sparse58
theorem done54 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,3,-4) (1,1,0) R10NegZExceptions m43 :=
  branch (B:=R10NegZExceptions) (prev:=m43) (post:=m54) (b:=(-3,3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells54) eq54 done55 done56 done57 done58
theorem done60 : Certified 23 29 dirs23 dirs29 (5,2,5) (-5,3,-8) (1,1,0) R10NegZExceptions m59 :=
  terminal (B:=R10NegZExceptions) (prev:=m59) (post:=m60) (b:=(-5,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells60) eq60 sparse60
theorem done61 : Certified 23 29 dirs23 dirs29 (5,2,5) (-5,1,-8) (1,1,0) R10NegZExceptions m59 :=
  terminal (B:=R10NegZExceptions) (prev:=m59) (post:=m61) (b:=(-5,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells61) eq61 sparse61
theorem done62 : Certified 23 29 dirs23 dirs29 (5,2,5) (-7,3,-8) (1,1,0) R10NegZExceptions m59 :=
  terminal (B:=R10NegZExceptions) (prev:=m59) (post:=m62) (b:=(-7,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells62) eq62 sparse62
theorem done63 : Certified 23 29 dirs23 dirs29 (5,2,5) (-7,1,-8) (1,1,0) R10NegZExceptions m59 :=
  terminal (B:=R10NegZExceptions) (prev:=m59) (post:=m63) (b:=(-7,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells63) eq63 sparse63
theorem done59 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,1,-4) (1,1,0) R10NegZExceptions m43 :=
  branch (B:=R10NegZExceptions) (prev:=m43) (post:=m59) (b:=(-3,1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells59) eq59 done60 done61 done62 done63
theorem done43 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,1,-2) (1,1,0) R10NegZExceptions m0 :=
  branch (B:=R10NegZExceptions) (prev:=m0) (post:=m43) (b:=(-1,1,-2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=((cells43c0 ++ cells43c370) ++ cells43c740)) eq43 done44 done49 done54 done59
theorem done66 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,-1,-8) (1,1,0) R10NegZExceptions m65 :=
  terminal (B:=R10NegZExceptions) (prev:=m65) (post:=m66) (b:=(-1,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells66) eq66 sparse66
theorem done67 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,-3,-8) (1,1,0) R10NegZExceptions m65 :=
  terminal (B:=R10NegZExceptions) (prev:=m65) (post:=m67) (b:=(-1,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells67) eq67 sparse67
theorem done68 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,-1,-8) (1,1,0) R10NegZExceptions m65 :=
  terminal (B:=R10NegZExceptions) (prev:=m65) (post:=m68) (b:=(-3,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells68) eq68 sparse68
theorem done69 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,-3,-8) (1,1,0) R10NegZExceptions m65 :=
  terminal (B:=R10NegZExceptions) (prev:=m65) (post:=m69) (b:=(-3,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells69) eq69 sparse69
theorem done65 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,-1,-4) (1,1,0) R10NegZExceptions m64 :=
  branch (B:=R10NegZExceptions) (prev:=m64) (post:=m65) (b:=(-1,-1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells65) eq65 done66 done67 done68 done69
theorem done71 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,-5,-8) (1,1,0) R10NegZExceptions m70 :=
  terminal (B:=R10NegZExceptions) (prev:=m70) (post:=m71) (b:=(-1,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells71) eq71 sparse71
theorem done72 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,-7,-8) (1,1,0) R10NegZExceptions m70 :=
  terminal (B:=R10NegZExceptions) (prev:=m70) (post:=m72) (b:=(-1,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells72) eq72 sparse72
theorem done73 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,-5,-8) (1,1,0) R10NegZExceptions m70 :=
  terminal (B:=R10NegZExceptions) (prev:=m70) (post:=m73) (b:=(-3,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells73) eq73 sparse73
theorem done74 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,-7,-8) (1,1,0) R10NegZExceptions m70 :=
  terminal (B:=R10NegZExceptions) (prev:=m70) (post:=m74) (b:=(-3,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells74) eq74 sparse74
theorem done70 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,-3,-4) (1,1,0) R10NegZExceptions m64 :=
  branch (B:=R10NegZExceptions) (prev:=m64) (post:=m70) (b:=(-1,-3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells70) eq70 done71 done72 done73 done74
theorem done76 : Certified 23 29 dirs23 dirs29 (5,2,5) (-5,-1,-8) (1,1,0) R10NegZExceptions m75 :=
  terminal (B:=R10NegZExceptions) (prev:=m75) (post:=m76) (b:=(-5,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells76) eq76 sparse76
theorem done77 : Certified 23 29 dirs23 dirs29 (5,2,5) (-5,-3,-8) (1,1,0) R10NegZExceptions m75 :=
  terminal (B:=R10NegZExceptions) (prev:=m75) (post:=m77) (b:=(-5,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells77) eq77 sparse77
theorem done78 : Certified 23 29 dirs23 dirs29 (5,2,5) (-7,-1,-8) (1,1,0) R10NegZExceptions m75 :=
  terminal (B:=R10NegZExceptions) (prev:=m75) (post:=m78) (b:=(-7,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells78) eq78 sparse78
theorem done79 : Certified 23 29 dirs23 dirs29 (5,2,5) (-7,-3,-8) (1,1,0) R10NegZExceptions m75 :=
  terminal (B:=R10NegZExceptions) (prev:=m75) (post:=m79) (b:=(-7,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells79) eq79 sparse79
theorem done75 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,-1,-4) (1,1,0) R10NegZExceptions m64 :=
  branch (B:=R10NegZExceptions) (prev:=m64) (post:=m75) (b:=(-3,-1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells75) eq75 done76 done77 done78 done79
theorem done81 : Certified 23 29 dirs23 dirs29 (5,2,5) (-5,-5,-8) (1,1,0) R10NegZExceptions m80 :=
  terminal (B:=R10NegZExceptions) (prev:=m80) (post:=m81) (b:=(-5,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells81) eq81 sparse81
theorem done82 : Certified 23 29 dirs23 dirs29 (5,2,5) (-5,-7,-8) (1,1,0) R10NegZExceptions m80 :=
  terminal (B:=R10NegZExceptions) (prev:=m80) (post:=m82) (b:=(-5,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells82) eq82 sparse82
theorem done83 : Certified 23 29 dirs23 dirs29 (5,2,5) (-7,-5,-8) (1,1,0) R10NegZExceptions m80 :=
  terminal (B:=R10NegZExceptions) (prev:=m80) (post:=m83) (b:=(-7,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells83) eq83 sparse83
theorem done84 : Certified 23 29 dirs23 dirs29 (5,2,5) (-7,-7,-8) (1,1,0) R10NegZExceptions m80 :=
  terminal (B:=R10NegZExceptions) (prev:=m80) (post:=m84) (b:=(-7,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells84) eq84 sparse84
theorem done80 : Certified 23 29 dirs23 dirs29 (5,2,5) (-3,-3,-4) (1,1,0) R10NegZExceptions m64 :=
  branch (B:=R10NegZExceptions) (prev:=m64) (post:=m80) (b:=(-3,-3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells80) eq80 done81 done82 done83 done84
theorem done64 : Certified 23 29 dirs23 dirs29 (5,2,5) (-1,-1,-2) (1,1,0) R10NegZExceptions m0 :=
  branch (B:=R10NegZExceptions) (prev:=m0) (post:=m64) (b:=(-1,-1,-2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=((cells64c0 ++ cells64c370) ++ cells64c740)) eq64 done65 done70 done75 done80
theorem done0 : Certified 23 29 dirs23 dirs29 (5,2,5) (0,0,-1) (1,1,0) R10NegZExceptions 0 :=
  branch (B:=R10NegZExceptions) (prev:=0) (post:=m0) (b:=(0,0,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(5,2,5)) (r:=(1,1,0)) (vs:=cells0) eq0 done1 done22 done43 done64
theorem complete : Certified 23 29 dirs23 dirs29 (5,2,5) (0,0,-1) (1,1,0) R10NegZExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8R10NegZ
