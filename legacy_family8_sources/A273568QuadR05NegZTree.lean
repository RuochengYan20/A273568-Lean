import A273568QuadR05NegZBlock0
import A273568QuadR05NegZBlock1
import A273568QuadR05NegZBlock2
import A273568QuadR05NegZBlock3
import A273568QuadR05NegZBlock4
import A273568QuadR05NegZBlock5
import A273568QuadR05NegZBlock6
import A273568QuadR05NegZBlock7
import A273568QuadR05NegZBlock8
import A273568QuadR05NegZBlock9
import A273568QuadR05NegZBlock10
import A273568QuadR05NegZBlock11
import A273568QuadR05NegZBlock12
namespace Sun273568.Quad.Face8R05NegZ
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done1 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,1,-2) (1,1,0) R05NegZExceptions m0 :=
  terminal (B:=R05NegZExceptions) (prev:=m0) (post:=m1) (b:=(1,1,-2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells1) eq1 sparse1
theorem done3 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,-1,-4) (1,1,0) R05NegZExceptions m2 :=
  terminal (B:=R05NegZExceptions) (prev:=m2) (post:=m3) (b:=(3,-1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells3) eq3 sparse3
theorem done4 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,-3,-4) (1,1,0) R05NegZExceptions m2 :=
  terminal (B:=R05NegZExceptions) (prev:=m2) (post:=m4) (b:=(3,-3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells4) eq4 sparse4
theorem done6 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,-1,-8) (1,1,0) R05NegZExceptions m5 :=
  terminal (B:=R05NegZExceptions) (prev:=m5) (post:=m6) (b:=(3,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells6) eq6 sparse6
theorem done7 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,-3,-8) (1,1,0) R05NegZExceptions m5 :=
  terminal (B:=R05NegZExceptions) (prev:=m5) (post:=m7) (b:=(3,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells7) eq7 sparse7
theorem done8 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,-1,-8) (1,1,0) R05NegZExceptions m5 :=
  terminal (B:=R05NegZExceptions) (prev:=m5) (post:=m8) (b:=(1,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells8) eq8 sparse8
theorem done9 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,-3,-8) (1,1,0) R05NegZExceptions m5 :=
  terminal (B:=R05NegZExceptions) (prev:=m5) (post:=m9) (b:=(1,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells9) eq9 sparse9
theorem done5 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,-1,-4) (1,1,0) R05NegZExceptions m2 :=
  branch (B:=R05NegZExceptions) (prev:=m2) (post:=m5) (b:=(1,-1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells5) eq5 done6 done7 done8 done9
theorem done11 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,-5,-8) (1,1,0) R05NegZExceptions m10 :=
  terminal (B:=R05NegZExceptions) (prev:=m10) (post:=m11) (b:=(3,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells11) eq11 sparse11
theorem done12 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,-7,-8) (1,1,0) R05NegZExceptions m10 :=
  terminal (B:=R05NegZExceptions) (prev:=m10) (post:=m12) (b:=(3,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells12) eq12 sparse12
theorem done13 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,-5,-8) (1,1,0) R05NegZExceptions m10 :=
  terminal (B:=R05NegZExceptions) (prev:=m10) (post:=m13) (b:=(1,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells13) eq13 sparse13
theorem done14 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,-7,-8) (1,1,0) R05NegZExceptions m10 :=
  terminal (B:=R05NegZExceptions) (prev:=m10) (post:=m14) (b:=(1,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells14) eq14 sparse14
theorem done10 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,-3,-4) (1,1,0) R05NegZExceptions m2 :=
  branch (B:=R05NegZExceptions) (prev:=m2) (post:=m10) (b:=(1,-3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells10) eq10 done11 done12 done13 done14
theorem done2 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,-1,-2) (1,1,0) R05NegZExceptions m0 :=
  branch (B:=R05NegZExceptions) (prev:=m0) (post:=m2) (b:=(1,-1,-2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=((cells2c0 ++ cells2c370) ++ cells2c740)) eq2 done3 done4 done5 done10
theorem done17 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,7,-8) (1,1,0) R05NegZExceptions m16 :=
  terminal (B:=R05NegZExceptions) (prev:=m16) (post:=m17) (b:=(-1,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells17) eq17 sparse17
theorem done18 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,5,-8) (1,1,0) R05NegZExceptions m16 :=
  terminal (B:=R05NegZExceptions) (prev:=m16) (post:=m18) (b:=(-1,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,7,-8) (1,1,0) R05NegZExceptions m16 :=
  terminal (B:=R05NegZExceptions) (prev:=m16) (post:=m19) (b:=(-3,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells19) eq19 sparse19
theorem done20 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,5,-8) (1,1,0) R05NegZExceptions m16 :=
  terminal (B:=R05NegZExceptions) (prev:=m16) (post:=m20) (b:=(-3,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells20) eq20 sparse20
theorem done16 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,3,-4) (1,1,0) R05NegZExceptions m15 :=
  branch (B:=R05NegZExceptions) (prev:=m15) (post:=m16) (b:=(-1,3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells16) eq16 done17 done18 done19 done20
theorem done22 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,3,-8) (1,1,0) R05NegZExceptions m21 :=
  terminal (B:=R05NegZExceptions) (prev:=m21) (post:=m22) (b:=(-1,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells22) eq22 sparse22
theorem done23 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,1,-8) (1,1,0) R05NegZExceptions m21 :=
  terminal (B:=R05NegZExceptions) (prev:=m21) (post:=m23) (b:=(-1,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells23) eq23 sparse23
theorem done24 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,3,-8) (1,1,0) R05NegZExceptions m21 :=
  terminal (B:=R05NegZExceptions) (prev:=m21) (post:=m24) (b:=(-3,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells24) eq24 sparse24
theorem done25 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,1,-8) (1,1,0) R05NegZExceptions m21 :=
  terminal (B:=R05NegZExceptions) (prev:=m21) (post:=m25) (b:=(-3,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells25) eq25 sparse25
theorem done21 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,1,-4) (1,1,0) R05NegZExceptions m15 :=
  branch (B:=R05NegZExceptions) (prev:=m15) (post:=m21) (b:=(-1,1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells21) eq21 done22 done23 done24 done25
theorem done27 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,7,-8) (1,1,0) R05NegZExceptions m26 :=
  terminal (B:=R05NegZExceptions) (prev:=m26) (post:=m27) (b:=(-5,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells27) eq27 sparse27
theorem done28 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,5,-8) (1,1,0) R05NegZExceptions m26 :=
  terminal (B:=R05NegZExceptions) (prev:=m26) (post:=m28) (b:=(-5,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells28) eq28 sparse28
theorem done29 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,7,-8) (1,1,0) R05NegZExceptions m26 :=
  terminal (B:=R05NegZExceptions) (prev:=m26) (post:=m29) (b:=(-7,7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells29) eq29 sparse29
theorem done30 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,5,-8) (1,1,0) R05NegZExceptions m26 :=
  terminal (B:=R05NegZExceptions) (prev:=m26) (post:=m30) (b:=(-7,5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells30) eq30 sparse30
theorem done26 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,3,-4) (1,1,0) R05NegZExceptions m15 :=
  branch (B:=R05NegZExceptions) (prev:=m15) (post:=m26) (b:=(-3,3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells26) eq26 done27 done28 done29 done30
theorem done32 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,3,-8) (1,1,0) R05NegZExceptions m31 :=
  terminal (B:=R05NegZExceptions) (prev:=m31) (post:=m32) (b:=(-5,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells32) eq32 sparse32
theorem done33 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,1,-8) (1,1,0) R05NegZExceptions m31 :=
  terminal (B:=R05NegZExceptions) (prev:=m31) (post:=m33) (b:=(-5,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells33) eq33 sparse33
theorem done34 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,3,-8) (1,1,0) R05NegZExceptions m31 :=
  terminal (B:=R05NegZExceptions) (prev:=m31) (post:=m34) (b:=(-7,3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells34) eq34 sparse34
theorem done35 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,1,-8) (1,1,0) R05NegZExceptions m31 :=
  terminal (B:=R05NegZExceptions) (prev:=m31) (post:=m35) (b:=(-7,1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells35) eq35 sparse35
theorem done31 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,1,-4) (1,1,0) R05NegZExceptions m15 :=
  branch (B:=R05NegZExceptions) (prev:=m15) (post:=m31) (b:=(-3,1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells31) eq31 done32 done33 done34 done35
theorem done15 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,1,-2) (1,1,0) R05NegZExceptions m0 :=
  branch (B:=R05NegZExceptions) (prev:=m0) (post:=m15) (b:=(-1,1,-2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=((cells15c0 ++ cells15c370) ++ cells15c740)) eq15 done16 done21 done26 done31
theorem done38 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,-1,-8) (1,1,0) R05NegZExceptions m37 :=
  terminal (B:=R05NegZExceptions) (prev:=m37) (post:=m38) (b:=(-1,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells38) eq38 sparse38
theorem done39 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,-3,-8) (1,1,0) R05NegZExceptions m37 :=
  terminal (B:=R05NegZExceptions) (prev:=m37) (post:=m39) (b:=(-1,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells39) eq39 sparse39
theorem done40 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,-1,-8) (1,1,0) R05NegZExceptions m37 :=
  terminal (B:=R05NegZExceptions) (prev:=m37) (post:=m40) (b:=(-3,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells40) eq40 sparse40
theorem done41 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,-3,-8) (1,1,0) R05NegZExceptions m37 :=
  terminal (B:=R05NegZExceptions) (prev:=m37) (post:=m41) (b:=(-3,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells41) eq41 sparse41
theorem done37 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,-1,-4) (1,1,0) R05NegZExceptions m36 :=
  branch (B:=R05NegZExceptions) (prev:=m36) (post:=m37) (b:=(-1,-1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells37) eq37 done38 done39 done40 done41
theorem done43 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,-5,-8) (1,1,0) R05NegZExceptions m42 :=
  terminal (B:=R05NegZExceptions) (prev:=m42) (post:=m43) (b:=(-1,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells43) eq43 sparse43
theorem done44 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,-7,-8) (1,1,0) R05NegZExceptions m42 :=
  terminal (B:=R05NegZExceptions) (prev:=m42) (post:=m44) (b:=(-1,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells44) eq44 sparse44
theorem done45 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,-5,-8) (1,1,0) R05NegZExceptions m42 :=
  terminal (B:=R05NegZExceptions) (prev:=m42) (post:=m45) (b:=(-3,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells45) eq45 sparse45
theorem done46 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,-7,-8) (1,1,0) R05NegZExceptions m42 :=
  terminal (B:=R05NegZExceptions) (prev:=m42) (post:=m46) (b:=(-3,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells46) eq46 sparse46
theorem done42 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,-3,-4) (1,1,0) R05NegZExceptions m36 :=
  branch (B:=R05NegZExceptions) (prev:=m36) (post:=m42) (b:=(-1,-3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells42) eq42 done43 done44 done45 done46
theorem done48 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,-1,-8) (1,1,0) R05NegZExceptions m47 :=
  terminal (B:=R05NegZExceptions) (prev:=m47) (post:=m48) (b:=(-5,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells48) eq48 sparse48
theorem done49 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,-3,-8) (1,1,0) R05NegZExceptions m47 :=
  terminal (B:=R05NegZExceptions) (prev:=m47) (post:=m49) (b:=(-5,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells49) eq49 sparse49
theorem done50 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,-1,-8) (1,1,0) R05NegZExceptions m47 :=
  terminal (B:=R05NegZExceptions) (prev:=m47) (post:=m50) (b:=(-7,-1,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells50) eq50 sparse50
theorem done51 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,-3,-8) (1,1,0) R05NegZExceptions m47 :=
  terminal (B:=R05NegZExceptions) (prev:=m47) (post:=m51) (b:=(-7,-3,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells51) eq51 sparse51
theorem done47 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,-1,-4) (1,1,0) R05NegZExceptions m36 :=
  branch (B:=R05NegZExceptions) (prev:=m36) (post:=m47) (b:=(-3,-1,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells47) eq47 done48 done49 done50 done51
theorem done53 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,-5,-8) (1,1,0) R05NegZExceptions m52 :=
  terminal (B:=R05NegZExceptions) (prev:=m52) (post:=m53) (b:=(-5,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells53) eq53 sparse53
theorem done54 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,-7,-8) (1,1,0) R05NegZExceptions m52 :=
  terminal (B:=R05NegZExceptions) (prev:=m52) (post:=m54) (b:=(-5,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells54) eq54 sparse54
theorem done55 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,-5,-8) (1,1,0) R05NegZExceptions m52 :=
  terminal (B:=R05NegZExceptions) (prev:=m52) (post:=m55) (b:=(-7,-5,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells55) eq55 sparse55
theorem done56 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,-7,-8) (1,1,0) R05NegZExceptions m52 :=
  terminal (B:=R05NegZExceptions) (prev:=m52) (post:=m56) (b:=(-7,-7,-8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells56) eq56 sparse56
theorem done52 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,-3,-4) (1,1,0) R05NegZExceptions m36 :=
  branch (B:=R05NegZExceptions) (prev:=m36) (post:=m52) (b:=(-3,-3,-4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells52) eq52 done53 done54 done55 done56
theorem done36 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,-1,-2) (1,1,0) R05NegZExceptions m0 :=
  branch (B:=R05NegZExceptions) (prev:=m0) (post:=m36) (b:=(-1,-1,-2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=(cells36c0 ++ cells36c370)) eq36 done37 done42 done47 done52
theorem done0 : Certified 23 29 dirs23 dirs29 (2,5,5) (0,0,-1) (1,1,0) R05NegZExceptions 0 :=
  branch (B:=R05NegZExceptions) (prev:=0) (post:=m0) (b:=(0,0,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,1,0)) (vs:=cells0) eq0 done1 done2 done15 done36
theorem complete : Certified 23 29 dirs23 dirs29 (2,5,5) (0,0,-1) (1,1,0) R05NegZExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8R05NegZ
