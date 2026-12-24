import A273568QuadBlock0
import A273568QuadBlock1
import A273568QuadBlock2
import A273568QuadBlock3
import A273568QuadBlock4
import A273568QuadBlock5
import A273568QuadBlock6
import A273568QuadBlock7
import A273568QuadBlock8
namespace Sun273568.Quad.Face8
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done2 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,3,3) (0,1,1) sampleExceptions m1 :=
  terminal (B:=sampleExceptions) (prev:=m1) (post:=m2) (b:=(4,3,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells2) eq2 sparse2
theorem done3 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,1,1) (0,1,1) sampleExceptions m1 :=
  terminal (B:=sampleExceptions) (prev:=m1) (post:=m3) (b:=(4,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells3) eq3 sparse3
theorem done4 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,3,1) (0,1,1) sampleExceptions m1 :=
  terminal (B:=sampleExceptions) (prev:=m1) (post:=m4) (b:=(4,3,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells4) eq4 sparse4
theorem done5 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,1,3) (0,1,1) sampleExceptions m1 :=
  terminal (B:=sampleExceptions) (prev:=m1) (post:=m5) (b:=(4,1,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells5) eq5 sparse5
theorem done1 : Certified 23 29 dirs23 dirs29 (0,1,3) (2,1,1) (0,1,1) sampleExceptions m0 :=
  branch (B:=sampleExceptions) (prev:=m0) (post:=m1) (b:=(2,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells1) eq1 done2 done3 done4 done5
theorem done8 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-1,-1) (0,1,1) sampleExceptions m7 :=
  terminal (B:=sampleExceptions) (prev:=m7) (post:=m8) (b:=(8,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells8) eq8 sparse8
theorem done9 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-3,-3) (0,1,1) sampleExceptions m7 :=
  terminal (B:=sampleExceptions) (prev:=m7) (post:=m9) (b:=(8,-3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells9) eq9 sparse9
theorem done10 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-1,-3) (0,1,1) sampleExceptions m7 :=
  terminal (B:=sampleExceptions) (prev:=m7) (post:=m10) (b:=(8,-1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-3,-1) (0,1,1) sampleExceptions m7 :=
  terminal (B:=sampleExceptions) (prev:=m7) (post:=m11) (b:=(8,-3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells11) eq11 sparse11
theorem done7 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,-1,-1) (0,1,1) sampleExceptions m6 :=
  branch (B:=sampleExceptions) (prev:=m6) (post:=m7) (b:=(4,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells7) eq7 done8 done9 done10 done11
theorem done13 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-5,-5) (0,1,1) sampleExceptions m12 :=
  terminal (B:=sampleExceptions) (prev:=m12) (post:=m13) (b:=(8,-5,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells13) eq13 sparse13
theorem done14 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-7,-7) (0,1,1) sampleExceptions m12 :=
  terminal (B:=sampleExceptions) (prev:=m12) (post:=m14) (b:=(8,-7,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells14) eq14 sparse14
theorem done15 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-5,-7) (0,1,1) sampleExceptions m12 :=
  terminal (B:=sampleExceptions) (prev:=m12) (post:=m15) (b:=(8,-5,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells15) eq15 sparse15
theorem done16 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-7,-5) (0,1,1) sampleExceptions m12 :=
  terminal (B:=sampleExceptions) (prev:=m12) (post:=m16) (b:=(8,-7,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells16) eq16 sparse16
theorem done12 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,-3,-3) (0,1,1) sampleExceptions m6 :=
  branch (B:=sampleExceptions) (prev:=m6) (post:=m12) (b:=(4,-3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells12) eq12 done13 done14 done15 done16
theorem done18 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-1,-5) (0,1,1) sampleExceptions m17 :=
  terminal (B:=sampleExceptions) (prev:=m17) (post:=m18) (b:=(8,-1,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-3,-7) (0,1,1) sampleExceptions m17 :=
  terminal (B:=sampleExceptions) (prev:=m17) (post:=m19) (b:=(8,-3,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells19) eq19 sparse19
theorem done20 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-1,-7) (0,1,1) sampleExceptions m17 :=
  terminal (B:=sampleExceptions) (prev:=m17) (post:=m20) (b:=(8,-1,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells20) eq20 sparse20
theorem done21 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-3,-5) (0,1,1) sampleExceptions m17 :=
  terminal (B:=sampleExceptions) (prev:=m17) (post:=m21) (b:=(8,-3,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells21) eq21 sparse21
theorem done17 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,-1,-3) (0,1,1) sampleExceptions m6 :=
  branch (B:=sampleExceptions) (prev:=m6) (post:=m17) (b:=(4,-1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells17) eq17 done18 done19 done20 done21
theorem done23 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-5,-1) (0,1,1) sampleExceptions m22 :=
  terminal (B:=sampleExceptions) (prev:=m22) (post:=m23) (b:=(8,-5,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells23) eq23 sparse23
theorem done24 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-7,-3) (0,1,1) sampleExceptions m22 :=
  terminal (B:=sampleExceptions) (prev:=m22) (post:=m24) (b:=(8,-7,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells24) eq24 sparse24
theorem done25 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-5,-3) (0,1,1) sampleExceptions m22 :=
  terminal (B:=sampleExceptions) (prev:=m22) (post:=m25) (b:=(8,-5,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells25) eq25 sparse25
theorem done26 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,-7,-1) (0,1,1) sampleExceptions m22 :=
  terminal (B:=sampleExceptions) (prev:=m22) (post:=m26) (b:=(8,-7,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells26) eq26 sparse26
theorem done22 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,-3,-1) (0,1,1) sampleExceptions m6 :=
  branch (B:=sampleExceptions) (prev:=m6) (post:=m22) (b:=(4,-3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells22) eq22 done23 done24 done25 done26
theorem done6 : Certified 23 29 dirs23 dirs29 (0,1,3) (2,-1,-1) (0,1,1) sampleExceptions m0 :=
  branch (B:=sampleExceptions) (prev:=m0) (post:=m6) (b:=(2,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=((cells6c0 ++ cells6c370) ++ cells6c740)) eq6 done7 done12 done17 done22
theorem done28 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,3,-1) (0,1,1) sampleExceptions m27 :=
  terminal (B:=sampleExceptions) (prev:=m27) (post:=m28) (b:=(4,3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells28) eq28 sparse28
theorem done30 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,3,-5) (0,1,1) sampleExceptions m29 :=
  terminal (B:=sampleExceptions) (prev:=m29) (post:=m30) (b:=(8,3,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells30) eq30 sparse30
theorem done31 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,1,-7) (0,1,1) sampleExceptions m29 :=
  terminal (B:=sampleExceptions) (prev:=m29) (post:=m31) (b:=(8,1,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells31) eq31 sparse31
theorem done32 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,3,-7) (0,1,1) sampleExceptions m29 :=
  terminal (B:=sampleExceptions) (prev:=m29) (post:=m32) (b:=(8,3,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells32) eq32 sparse32
theorem done33 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,1,-5) (0,1,1) sampleExceptions m29 :=
  terminal (B:=sampleExceptions) (prev:=m29) (post:=m33) (b:=(8,1,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells33) eq33 sparse33
theorem done29 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,1,-3) (0,1,1) sampleExceptions m27 :=
  branch (B:=sampleExceptions) (prev:=m27) (post:=m29) (b:=(4,1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells29) eq29 done30 done31 done32 done33
theorem done35 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,7,-5) (0,1,1) sampleExceptions m34 :=
  terminal (B:=sampleExceptions) (prev:=m34) (post:=m35) (b:=(8,7,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells35) eq35 sparse35
theorem done36 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,5,-7) (0,1,1) sampleExceptions m34 :=
  terminal (B:=sampleExceptions) (prev:=m34) (post:=m36) (b:=(8,5,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells36) eq36 sparse36
theorem done37 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,7,-7) (0,1,1) sampleExceptions m34 :=
  terminal (B:=sampleExceptions) (prev:=m34) (post:=m37) (b:=(8,7,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells37) eq37 sparse37
theorem done38 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,5,-5) (0,1,1) sampleExceptions m34 :=
  terminal (B:=sampleExceptions) (prev:=m34) (post:=m38) (b:=(8,5,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells38) eq38 sparse38
theorem done34 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,3,-3) (0,1,1) sampleExceptions m27 :=
  branch (B:=sampleExceptions) (prev:=m27) (post:=m34) (b:=(4,3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells34) eq34 done35 done36 done37 done38
theorem done40 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,3,-1) (0,1,1) sampleExceptions m39 :=
  terminal (B:=sampleExceptions) (prev:=m39) (post:=m40) (b:=(8,3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells40) eq40 sparse40
theorem done41 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,1,-3) (0,1,1) sampleExceptions m39 :=
  terminal (B:=sampleExceptions) (prev:=m39) (post:=m41) (b:=(8,1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells41) eq41 sparse41
theorem done42 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,3,-3) (0,1,1) sampleExceptions m39 :=
  terminal (B:=sampleExceptions) (prev:=m39) (post:=m42) (b:=(8,3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells42) eq42 sparse42
theorem done43 : Certified 23 29 dirs23 dirs29 (0,1,3) (8,1,-1) (0,1,1) sampleExceptions m39 :=
  terminal (B:=sampleExceptions) (prev:=m39) (post:=m43) (b:=(8,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells43) eq43 sparse43
theorem done39 : Certified 23 29 dirs23 dirs29 (0,1,3) (4,1,-1) (0,1,1) sampleExceptions m27 :=
  branch (B:=sampleExceptions) (prev:=m27) (post:=m39) (b:=(4,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells39) eq39 done40 done41 done42 done43
theorem done27 : Certified 23 29 dirs23 dirs29 (0,1,3) (2,1,-1) (0,1,1) sampleExceptions m0 :=
  branch (B:=sampleExceptions) (prev:=m0) (post:=m27) (b:=(2,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=((cells27c0 ++ cells27c370) ++ cells27c740)) eq27 done28 done29 done34 done39
theorem done44 : Certified 23 29 dirs23 dirs29 (0,1,3) (2,-1,1) (0,1,1) sampleExceptions m0 :=
  terminal (B:=sampleExceptions) (prev:=m0) (post:=m44) (b:=(2,-1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells44) eq44 sparse44
theorem done0 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,0,0) (0,1,1) sampleExceptions 0 :=
  branch (B:=sampleExceptions) (prev:=0) (post:=m0) (b:=(1,0,0)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells0) eq0 done1 done6 done27 done44
theorem complete : Certified 23 29 dirs23 dirs29 (0,1,3) (1,0,0) (0,1,1) sampleExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8
