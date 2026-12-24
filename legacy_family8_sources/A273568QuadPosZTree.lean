import A273568QuadPosZBlock0
import A273568QuadPosZBlock1
import A273568QuadPosZBlock2
import A273568QuadPosZBlock3
import A273568QuadPosZBlock4
import A273568QuadPosZBlock5
import A273568QuadPosZBlock6
import A273568QuadPosZBlock7
import A273568QuadPosZBlock8
import A273568QuadPosZBlock9
import A273568QuadPosZBlock10
import A273568QuadPosZBlock11
namespace Sun273568.Quad.Face8PosZ
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done2 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,3,4) (1,1,0) PosZExceptions m1 :=
  terminal (B:=PosZExceptions) (prev:=m1) (post:=m2) (b:=(3,3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells2) eq2 sparse2
theorem done3 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,1,4) (1,1,0) PosZExceptions m1 :=
  terminal (B:=PosZExceptions) (prev:=m1) (post:=m3) (b:=(3,1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells3) eq3 sparse3
theorem done5 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,7,8) (1,1,0) PosZExceptions m4 :=
  terminal (B:=PosZExceptions) (prev:=m4) (post:=m5) (b:=(3,7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells5) eq5 sparse5
theorem done6 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,5,8) (1,1,0) PosZExceptions m4 :=
  terminal (B:=PosZExceptions) (prev:=m4) (post:=m6) (b:=(3,5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells6) eq6 sparse6
theorem done7 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,7,8) (1,1,0) PosZExceptions m4 :=
  terminal (B:=PosZExceptions) (prev:=m4) (post:=m7) (b:=(1,7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells7) eq7 sparse7
theorem done8 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,5,8) (1,1,0) PosZExceptions m4 :=
  terminal (B:=PosZExceptions) (prev:=m4) (post:=m8) (b:=(1,5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells8) eq8 sparse8
theorem done4 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,3,4) (1,1,0) PosZExceptions m1 :=
  branch (B:=PosZExceptions) (prev:=m1) (post:=m4) (b:=(1,3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells4) eq4 done5 done6 done7 done8
theorem done10 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,3,8) (1,1,0) PosZExceptions m9 :=
  terminal (B:=PosZExceptions) (prev:=m9) (post:=m10) (b:=(3,3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,1,8) (1,1,0) PosZExceptions m9 :=
  terminal (B:=PosZExceptions) (prev:=m9) (post:=m11) (b:=(3,1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells11) eq11 sparse11
theorem done12 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,3,8) (1,1,0) PosZExceptions m9 :=
  terminal (B:=PosZExceptions) (prev:=m9) (post:=m12) (b:=(1,3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells12) eq12 sparse12
theorem done13 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,1,8) (1,1,0) PosZExceptions m9 :=
  terminal (B:=PosZExceptions) (prev:=m9) (post:=m13) (b:=(1,1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells13) eq13 sparse13
theorem done9 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,1,4) (1,1,0) PosZExceptions m1 :=
  branch (B:=PosZExceptions) (prev:=m1) (post:=m9) (b:=(1,1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells9) eq9 done10 done11 done12 done13
theorem done1 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,1,2) (1,1,0) PosZExceptions m0 :=
  branch (B:=PosZExceptions) (prev:=m0) (post:=m1) (b:=(1,1,2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=(cells1c0 ++ cells1c370)) eq1 done2 done3 done4 done9
theorem done15 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,-1,4) (1,1,0) PosZExceptions m14 :=
  terminal (B:=PosZExceptions) (prev:=m14) (post:=m15) (b:=(3,-1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells15) eq15 sparse15
theorem done16 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,-3,4) (1,1,0) PosZExceptions m14 :=
  terminal (B:=PosZExceptions) (prev:=m14) (post:=m16) (b:=(3,-3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells16) eq16 sparse16
theorem done18 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,-1,8) (1,1,0) PosZExceptions m17 :=
  terminal (B:=PosZExceptions) (prev:=m17) (post:=m18) (b:=(3,-1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,-3,8) (1,1,0) PosZExceptions m17 :=
  terminal (B:=PosZExceptions) (prev:=m17) (post:=m19) (b:=(3,-3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells19) eq19 sparse19
theorem done20 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,-1,8) (1,1,0) PosZExceptions m17 :=
  terminal (B:=PosZExceptions) (prev:=m17) (post:=m20) (b:=(1,-1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells20) eq20 sparse20
theorem done21 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,-3,8) (1,1,0) PosZExceptions m17 :=
  terminal (B:=PosZExceptions) (prev:=m17) (post:=m21) (b:=(1,-3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells21) eq21 sparse21
theorem done17 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,-1,4) (1,1,0) PosZExceptions m14 :=
  branch (B:=PosZExceptions) (prev:=m14) (post:=m17) (b:=(1,-1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells17) eq17 done18 done19 done20 done21
theorem done23 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,-5,8) (1,1,0) PosZExceptions m22 :=
  terminal (B:=PosZExceptions) (prev:=m22) (post:=m23) (b:=(3,-5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells23) eq23 sparse23
theorem done24 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,-7,8) (1,1,0) PosZExceptions m22 :=
  terminal (B:=PosZExceptions) (prev:=m22) (post:=m24) (b:=(3,-7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells24) eq24 sparse24
theorem done25 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,-5,8) (1,1,0) PosZExceptions m22 :=
  terminal (B:=PosZExceptions) (prev:=m22) (post:=m25) (b:=(1,-5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells25) eq25 sparse25
theorem done26 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,-7,8) (1,1,0) PosZExceptions m22 :=
  terminal (B:=PosZExceptions) (prev:=m22) (post:=m26) (b:=(1,-7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells26) eq26 sparse26
theorem done22 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,-3,4) (1,1,0) PosZExceptions m14 :=
  branch (B:=PosZExceptions) (prev:=m14) (post:=m22) (b:=(1,-3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells22) eq22 done23 done24 done25 done26
theorem done14 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,-1,2) (1,1,0) PosZExceptions m0 :=
  branch (B:=PosZExceptions) (prev:=m0) (post:=m14) (b:=(1,-1,2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=((cells14c0 ++ cells14c370) ++ cells14c740)) eq14 done15 done16 done17 done22
theorem done29 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,7,8) (1,1,0) PosZExceptions m28 :=
  terminal (B:=PosZExceptions) (prev:=m28) (post:=m29) (b:=(-1,7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells29) eq29 sparse29
theorem done30 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,5,8) (1,1,0) PosZExceptions m28 :=
  terminal (B:=PosZExceptions) (prev:=m28) (post:=m30) (b:=(-1,5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells30) eq30 sparse30
theorem done31 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,7,8) (1,1,0) PosZExceptions m28 :=
  terminal (B:=PosZExceptions) (prev:=m28) (post:=m31) (b:=(-3,7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells31) eq31 sparse31
theorem done32 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,5,8) (1,1,0) PosZExceptions m28 :=
  terminal (B:=PosZExceptions) (prev:=m28) (post:=m32) (b:=(-3,5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells32) eq32 sparse32
theorem done28 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,3,4) (1,1,0) PosZExceptions m27 :=
  branch (B:=PosZExceptions) (prev:=m27) (post:=m28) (b:=(-1,3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells28) eq28 done29 done30 done31 done32
theorem done34 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,3,8) (1,1,0) PosZExceptions m33 :=
  terminal (B:=PosZExceptions) (prev:=m33) (post:=m34) (b:=(-1,3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells34) eq34 sparse34
theorem done35 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,1,8) (1,1,0) PosZExceptions m33 :=
  terminal (B:=PosZExceptions) (prev:=m33) (post:=m35) (b:=(-1,1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells35) eq35 sparse35
theorem done36 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,3,8) (1,1,0) PosZExceptions m33 :=
  terminal (B:=PosZExceptions) (prev:=m33) (post:=m36) (b:=(-3,3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells36) eq36 sparse36
theorem done37 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,1,8) (1,1,0) PosZExceptions m33 :=
  terminal (B:=PosZExceptions) (prev:=m33) (post:=m37) (b:=(-3,1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells37) eq37 sparse37
theorem done33 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,1,4) (1,1,0) PosZExceptions m27 :=
  branch (B:=PosZExceptions) (prev:=m27) (post:=m33) (b:=(-1,1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells33) eq33 done34 done35 done36 done37
theorem done38 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,3,4) (1,1,0) PosZExceptions m27 :=
  terminal (B:=PosZExceptions) (prev:=m27) (post:=m38) (b:=(-3,3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells38) eq38 sparse38
theorem done39 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,1,4) (1,1,0) PosZExceptions m27 :=
  terminal (B:=PosZExceptions) (prev:=m27) (post:=m39) (b:=(-3,1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells39) eq39 sparse39
theorem done27 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,1,2) (1,1,0) PosZExceptions m0 :=
  branch (B:=PosZExceptions) (prev:=m0) (post:=m27) (b:=(-1,1,2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=(cells27c0 ++ cells27c370)) eq27 done28 done33 done38 done39
theorem done42 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,-1,8) (1,1,0) PosZExceptions m41 :=
  terminal (B:=PosZExceptions) (prev:=m41) (post:=m42) (b:=(-1,-1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells42) eq42 sparse42
theorem done43 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,-3,8) (1,1,0) PosZExceptions m41 :=
  terminal (B:=PosZExceptions) (prev:=m41) (post:=m43) (b:=(-1,-3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells43) eq43 sparse43
theorem done44 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,-1,8) (1,1,0) PosZExceptions m41 :=
  terminal (B:=PosZExceptions) (prev:=m41) (post:=m44) (b:=(-3,-1,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells44) eq44 sparse44
theorem done45 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,-3,8) (1,1,0) PosZExceptions m41 :=
  terminal (B:=PosZExceptions) (prev:=m41) (post:=m45) (b:=(-3,-3,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells45) eq45 sparse45
theorem done41 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,-1,4) (1,1,0) PosZExceptions m40 :=
  branch (B:=PosZExceptions) (prev:=m40) (post:=m41) (b:=(-1,-1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells41) eq41 done42 done43 done44 done45
theorem done47 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,-5,8) (1,1,0) PosZExceptions m46 :=
  terminal (B:=PosZExceptions) (prev:=m46) (post:=m47) (b:=(-1,-5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells47) eq47 sparse47
theorem done48 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,-7,8) (1,1,0) PosZExceptions m46 :=
  terminal (B:=PosZExceptions) (prev:=m46) (post:=m48) (b:=(-1,-7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells48) eq48 sparse48
theorem done49 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,-5,8) (1,1,0) PosZExceptions m46 :=
  terminal (B:=PosZExceptions) (prev:=m46) (post:=m49) (b:=(-3,-5,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells49) eq49 sparse49
theorem done50 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,-7,8) (1,1,0) PosZExceptions m46 :=
  terminal (B:=PosZExceptions) (prev:=m46) (post:=m50) (b:=(-3,-7,8)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells50) eq50 sparse50
theorem done46 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,-3,4) (1,1,0) PosZExceptions m40 :=
  branch (B:=PosZExceptions) (prev:=m40) (post:=m46) (b:=(-1,-3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells46) eq46 done47 done48 done49 done50
theorem done51 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,-1,4) (1,1,0) PosZExceptions m40 :=
  terminal (B:=PosZExceptions) (prev:=m40) (post:=m51) (b:=(-3,-1,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells51) eq51 sparse51
theorem done52 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,-3,4) (1,1,0) PosZExceptions m40 :=
  terminal (B:=PosZExceptions) (prev:=m40) (post:=m52) (b:=(-3,-3,4)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells52) eq52 sparse52
theorem done40 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,-1,2) (1,1,0) PosZExceptions m0 :=
  branch (B:=PosZExceptions) (prev:=m0) (post:=m40) (b:=(-1,-1,2)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=((cells40c0 ++ cells40c370) ++ cells40c740)) eq40 done41 done46 done51 done52
theorem done0 : Certified 23 29 dirs23 dirs29 (0,1,3) (0,0,1) (1,1,0) PosZExceptions 0 :=
  branch (B:=PosZExceptions) (prev:=0) (post:=m0) (b:=(0,0,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,1,0)) (vs:=cells0) eq0 done1 done14 done27 done40
theorem complete : Certified 23 29 dirs23 dirs29 (0,1,3) (0,0,1) (1,1,0) PosZExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8PosZ
