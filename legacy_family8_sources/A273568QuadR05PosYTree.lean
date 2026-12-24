import A273568QuadR05PosYBlock0
import A273568QuadR05PosYBlock1
import A273568QuadR05PosYBlock2
import A273568QuadR05PosYBlock3
import A273568QuadR05PosYBlock4
import A273568QuadR05PosYBlock5
import A273568QuadR05PosYBlock6
import A273568QuadR05PosYBlock7
import A273568QuadR05PosYBlock8
import A273568QuadR05PosYBlock9
import A273568QuadR05PosYBlock10
import A273568QuadR05PosYBlock11
import A273568QuadR05PosYBlock12
import A273568QuadR05PosYBlock13
namespace Sun273568.Quad.Face8R05PosY
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done2 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,4,3) (1,0,1) R05PosYExceptions m1 :=
  terminal (B:=R05PosYExceptions) (prev:=m1) (post:=m2) (b:=(3,4,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells2) eq2 sparse2
theorem done3 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,4,1) (1,0,1) R05PosYExceptions m1 :=
  terminal (B:=R05PosYExceptions) (prev:=m1) (post:=m3) (b:=(3,4,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells3) eq3 sparse3
theorem done5 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,8,3) (1,0,1) R05PosYExceptions m4 :=
  terminal (B:=R05PosYExceptions) (prev:=m4) (post:=m5) (b:=(3,8,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells5) eq5 sparse5
theorem done6 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,8,1) (1,0,1) R05PosYExceptions m4 :=
  terminal (B:=R05PosYExceptions) (prev:=m4) (post:=m6) (b:=(3,8,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells6) eq6 sparse6
theorem done7 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,8,1) (1,0,1) R05PosYExceptions m4 :=
  terminal (B:=R05PosYExceptions) (prev:=m4) (post:=m7) (b:=(1,8,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells7) eq7 sparse7
theorem done8 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,8,3) (1,0,1) R05PosYExceptions m4 :=
  terminal (B:=R05PosYExceptions) (prev:=m4) (post:=m8) (b:=(1,8,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells8) eq8 sparse8
theorem done4 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,4,1) (1,0,1) R05PosYExceptions m1 :=
  branch (B:=R05PosYExceptions) (prev:=m1) (post:=m4) (b:=(1,4,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells4) eq4 done5 done6 done7 done8
theorem done10 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,8,7) (1,0,1) R05PosYExceptions m9 :=
  terminal (B:=R05PosYExceptions) (prev:=m9) (post:=m10) (b:=(3,8,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,8,5) (1,0,1) R05PosYExceptions m9 :=
  terminal (B:=R05PosYExceptions) (prev:=m9) (post:=m11) (b:=(3,8,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells11) eq11 sparse11
theorem done12 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,8,5) (1,0,1) R05PosYExceptions m9 :=
  terminal (B:=R05PosYExceptions) (prev:=m9) (post:=m12) (b:=(1,8,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells12) eq12 sparse12
theorem done13 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,8,7) (1,0,1) R05PosYExceptions m9 :=
  terminal (B:=R05PosYExceptions) (prev:=m9) (post:=m13) (b:=(1,8,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells13) eq13 sparse13
theorem done9 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,4,3) (1,0,1) R05PosYExceptions m1 :=
  branch (B:=R05PosYExceptions) (prev:=m1) (post:=m9) (b:=(1,4,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells9) eq9 done10 done11 done12 done13
theorem done1 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,2,1) (1,0,1) R05PosYExceptions m0 :=
  branch (B:=R05PosYExceptions) (prev:=m0) (post:=m1) (b:=(1,2,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=((cells1c0 ++ cells1c370) ++ cells1c740)) eq1 done2 done3 done4 done9
theorem done15 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,4,-1) (1,0,1) R05PosYExceptions m14 :=
  terminal (B:=R05PosYExceptions) (prev:=m14) (post:=m15) (b:=(3,4,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells15) eq15 sparse15
theorem done16 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,4,-3) (1,0,1) R05PosYExceptions m14 :=
  terminal (B:=R05PosYExceptions) (prev:=m14) (post:=m16) (b:=(3,4,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells16) eq16 sparse16
theorem done18 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,8,-5) (1,0,1) R05PosYExceptions m17 :=
  terminal (B:=R05PosYExceptions) (prev:=m17) (post:=m18) (b:=(3,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,8,-7) (1,0,1) R05PosYExceptions m17 :=
  terminal (B:=R05PosYExceptions) (prev:=m17) (post:=m19) (b:=(3,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells19) eq19 sparse19
theorem done20 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,8,-7) (1,0,1) R05PosYExceptions m17 :=
  terminal (B:=R05PosYExceptions) (prev:=m17) (post:=m20) (b:=(1,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells20) eq20 sparse20
theorem done21 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,8,-5) (1,0,1) R05PosYExceptions m17 :=
  terminal (B:=R05PosYExceptions) (prev:=m17) (post:=m21) (b:=(1,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells21) eq21 sparse21
theorem done17 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,4,-3) (1,0,1) R05PosYExceptions m14 :=
  branch (B:=R05PosYExceptions) (prev:=m14) (post:=m17) (b:=(1,4,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells17) eq17 done18 done19 done20 done21
theorem done23 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,8,-1) (1,0,1) R05PosYExceptions m22 :=
  terminal (B:=R05PosYExceptions) (prev:=m22) (post:=m23) (b:=(3,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells23) eq23 sparse23
theorem done24 : Certified 23 29 dirs23 dirs29 (2,5,5) (3,8,-3) (1,0,1) R05PosYExceptions m22 :=
  terminal (B:=R05PosYExceptions) (prev:=m22) (post:=m24) (b:=(3,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells24) eq24 sparse24
theorem done25 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,8,-3) (1,0,1) R05PosYExceptions m22 :=
  terminal (B:=R05PosYExceptions) (prev:=m22) (post:=m25) (b:=(1,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells25) eq25 sparse25
theorem done26 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,8,-1) (1,0,1) R05PosYExceptions m22 :=
  terminal (B:=R05PosYExceptions) (prev:=m22) (post:=m26) (b:=(1,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells26) eq26 sparse26
theorem done22 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,4,-1) (1,0,1) R05PosYExceptions m14 :=
  branch (B:=R05PosYExceptions) (prev:=m14) (post:=m22) (b:=(1,4,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells22) eq22 done23 done24 done25 done26
theorem done14 : Certified 23 29 dirs23 dirs29 (2,5,5) (1,2,-1) (1,0,1) R05PosYExceptions m0 :=
  branch (B:=R05PosYExceptions) (prev:=m0) (post:=m14) (b:=(1,2,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=((cells14c0 ++ cells14c370) ++ cells14c740)) eq14 done15 done16 done17 done22
theorem done29 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,8,-1) (1,0,1) R05PosYExceptions m28 :=
  terminal (B:=R05PosYExceptions) (prev:=m28) (post:=m29) (b:=(-1,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells29) eq29 sparse29
theorem done30 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,8,-3) (1,0,1) R05PosYExceptions m28 :=
  terminal (B:=R05PosYExceptions) (prev:=m28) (post:=m30) (b:=(-1,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells30) eq30 sparse30
theorem done31 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,8,-3) (1,0,1) R05PosYExceptions m28 :=
  terminal (B:=R05PosYExceptions) (prev:=m28) (post:=m31) (b:=(-3,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells31) eq31 sparse31
theorem done32 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,8,-1) (1,0,1) R05PosYExceptions m28 :=
  terminal (B:=R05PosYExceptions) (prev:=m28) (post:=m32) (b:=(-3,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells32) eq32 sparse32
theorem done28 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,4,-1) (1,0,1) R05PosYExceptions m27 :=
  branch (B:=R05PosYExceptions) (prev:=m27) (post:=m28) (b:=(-1,4,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells28) eq28 done29 done30 done31 done32
theorem done34 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,8,-5) (1,0,1) R05PosYExceptions m33 :=
  terminal (B:=R05PosYExceptions) (prev:=m33) (post:=m34) (b:=(-1,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells34) eq34 sparse34
theorem done35 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,8,-7) (1,0,1) R05PosYExceptions m33 :=
  terminal (B:=R05PosYExceptions) (prev:=m33) (post:=m35) (b:=(-1,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells35) eq35 sparse35
theorem done36 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,8,-7) (1,0,1) R05PosYExceptions m33 :=
  terminal (B:=R05PosYExceptions) (prev:=m33) (post:=m36) (b:=(-3,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells36) eq36 sparse36
theorem done37 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,8,-5) (1,0,1) R05PosYExceptions m33 :=
  terminal (B:=R05PosYExceptions) (prev:=m33) (post:=m37) (b:=(-3,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells37) eq37 sparse37
theorem done33 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,4,-3) (1,0,1) R05PosYExceptions m27 :=
  branch (B:=R05PosYExceptions) (prev:=m27) (post:=m33) (b:=(-1,4,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells33) eq33 done34 done35 done36 done37
theorem done39 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,8,-5) (1,0,1) R05PosYExceptions m38 :=
  terminal (B:=R05PosYExceptions) (prev:=m38) (post:=m39) (b:=(-5,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells39) eq39 sparse39
theorem done40 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,8,-7) (1,0,1) R05PosYExceptions m38 :=
  terminal (B:=R05PosYExceptions) (prev:=m38) (post:=m40) (b:=(-5,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells40) eq40 sparse40
theorem done41 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,8,-7) (1,0,1) R05PosYExceptions m38 :=
  terminal (B:=R05PosYExceptions) (prev:=m38) (post:=m41) (b:=(-7,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells41) eq41 sparse41
theorem done42 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,8,-5) (1,0,1) R05PosYExceptions m38 :=
  terminal (B:=R05PosYExceptions) (prev:=m38) (post:=m42) (b:=(-7,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells42) eq42 sparse42
theorem done38 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,4,-3) (1,0,1) R05PosYExceptions m27 :=
  branch (B:=R05PosYExceptions) (prev:=m27) (post:=m38) (b:=(-3,4,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells38) eq38 done39 done40 done41 done42
theorem done44 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,8,-1) (1,0,1) R05PosYExceptions m43 :=
  terminal (B:=R05PosYExceptions) (prev:=m43) (post:=m44) (b:=(-5,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells44) eq44 sparse44
theorem done45 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,8,-3) (1,0,1) R05PosYExceptions m43 :=
  terminal (B:=R05PosYExceptions) (prev:=m43) (post:=m45) (b:=(-5,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells45) eq45 sparse45
theorem done46 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,8,-3) (1,0,1) R05PosYExceptions m43 :=
  terminal (B:=R05PosYExceptions) (prev:=m43) (post:=m46) (b:=(-7,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells46) eq46 sparse46
theorem done47 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,8,-1) (1,0,1) R05PosYExceptions m43 :=
  terminal (B:=R05PosYExceptions) (prev:=m43) (post:=m47) (b:=(-7,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells47) eq47 sparse47
theorem done43 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,4,-1) (1,0,1) R05PosYExceptions m27 :=
  branch (B:=R05PosYExceptions) (prev:=m27) (post:=m43) (b:=(-3,4,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells43) eq43 done44 done45 done46 done47
theorem done27 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,2,-1) (1,0,1) R05PosYExceptions m0 :=
  branch (B:=R05PosYExceptions) (prev:=m0) (post:=m27) (b:=(-1,2,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=((cells27c0 ++ cells27c370) ++ cells27c740)) eq27 done28 done33 done38 done43
theorem done50 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,8,7) (1,0,1) R05PosYExceptions m49 :=
  terminal (B:=R05PosYExceptions) (prev:=m49) (post:=m50) (b:=(-1,8,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells50) eq50 sparse50
theorem done51 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,8,5) (1,0,1) R05PosYExceptions m49 :=
  terminal (B:=R05PosYExceptions) (prev:=m49) (post:=m51) (b:=(-1,8,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells51) eq51 sparse51
theorem done52 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,8,5) (1,0,1) R05PosYExceptions m49 :=
  terminal (B:=R05PosYExceptions) (prev:=m49) (post:=m52) (b:=(-3,8,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells52) eq52 sparse52
theorem done53 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,8,7) (1,0,1) R05PosYExceptions m49 :=
  terminal (B:=R05PosYExceptions) (prev:=m49) (post:=m53) (b:=(-3,8,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells53) eq53 sparse53
theorem done49 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,4,3) (1,0,1) R05PosYExceptions m48 :=
  branch (B:=R05PosYExceptions) (prev:=m48) (post:=m49) (b:=(-1,4,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells49) eq49 done50 done51 done52 done53
theorem done55 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,8,3) (1,0,1) R05PosYExceptions m54 :=
  terminal (B:=R05PosYExceptions) (prev:=m54) (post:=m55) (b:=(-1,8,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells55) eq55 sparse55
theorem done56 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,8,1) (1,0,1) R05PosYExceptions m54 :=
  terminal (B:=R05PosYExceptions) (prev:=m54) (post:=m56) (b:=(-1,8,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells56) eq56 sparse56
theorem done57 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,8,1) (1,0,1) R05PosYExceptions m54 :=
  terminal (B:=R05PosYExceptions) (prev:=m54) (post:=m57) (b:=(-3,8,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells57) eq57 sparse57
theorem done58 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,8,3) (1,0,1) R05PosYExceptions m54 :=
  terminal (B:=R05PosYExceptions) (prev:=m54) (post:=m58) (b:=(-3,8,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells58) eq58 sparse58
theorem done54 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,4,1) (1,0,1) R05PosYExceptions m48 :=
  branch (B:=R05PosYExceptions) (prev:=m48) (post:=m54) (b:=(-1,4,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells54) eq54 done55 done56 done57 done58
theorem done60 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,8,3) (1,0,1) R05PosYExceptions m59 :=
  terminal (B:=R05PosYExceptions) (prev:=m59) (post:=m60) (b:=(-5,8,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells60) eq60 sparse60
theorem done61 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,8,1) (1,0,1) R05PosYExceptions m59 :=
  terminal (B:=R05PosYExceptions) (prev:=m59) (post:=m61) (b:=(-5,8,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells61) eq61 sparse61
theorem done62 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,8,1) (1,0,1) R05PosYExceptions m59 :=
  terminal (B:=R05PosYExceptions) (prev:=m59) (post:=m62) (b:=(-7,8,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells62) eq62 sparse62
theorem done63 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,8,3) (1,0,1) R05PosYExceptions m59 :=
  terminal (B:=R05PosYExceptions) (prev:=m59) (post:=m63) (b:=(-7,8,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells63) eq63 sparse63
theorem done59 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,4,1) (1,0,1) R05PosYExceptions m48 :=
  branch (B:=R05PosYExceptions) (prev:=m48) (post:=m59) (b:=(-3,4,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells59) eq59 done60 done61 done62 done63
theorem done65 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,8,7) (1,0,1) R05PosYExceptions m64 :=
  terminal (B:=R05PosYExceptions) (prev:=m64) (post:=m65) (b:=(-5,8,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells65) eq65 sparse65
theorem done66 : Certified 23 29 dirs23 dirs29 (2,5,5) (-5,8,5) (1,0,1) R05PosYExceptions m64 :=
  terminal (B:=R05PosYExceptions) (prev:=m64) (post:=m66) (b:=(-5,8,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells66) eq66 sparse66
theorem done67 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,8,5) (1,0,1) R05PosYExceptions m64 :=
  terminal (B:=R05PosYExceptions) (prev:=m64) (post:=m67) (b:=(-7,8,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells67) eq67 sparse67
theorem done68 : Certified 23 29 dirs23 dirs29 (2,5,5) (-7,8,7) (1,0,1) R05PosYExceptions m64 :=
  terminal (B:=R05PosYExceptions) (prev:=m64) (post:=m68) (b:=(-7,8,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells68) eq68 sparse68
theorem done64 : Certified 23 29 dirs23 dirs29 (2,5,5) (-3,4,3) (1,0,1) R05PosYExceptions m48 :=
  branch (B:=R05PosYExceptions) (prev:=m48) (post:=m64) (b:=(-3,4,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells64) eq64 done65 done66 done67 done68
theorem done48 : Certified 23 29 dirs23 dirs29 (2,5,5) (-1,2,1) (1,0,1) R05PosYExceptions m0 :=
  branch (B:=R05PosYExceptions) (prev:=m0) (post:=m48) (b:=(-1,2,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=((cells48c0 ++ cells48c370) ++ cells48c740)) eq48 done49 done54 done59 done64
theorem done0 : Certified 23 29 dirs23 dirs29 (2,5,5) (0,1,0) (1,0,1) R05PosYExceptions 0 :=
  branch (B:=R05PosYExceptions) (prev:=0) (post:=m0) (b:=(0,1,0)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(2,5,5)) (r:=(1,0,1)) (vs:=cells0) eq0 done1 done14 done27 done48
theorem complete : Certified 23 29 dirs23 dirs29 (2,5,5) (0,1,0) (1,0,1) R05PosYExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8R05PosY
