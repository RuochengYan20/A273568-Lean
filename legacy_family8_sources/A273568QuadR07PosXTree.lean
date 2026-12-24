import A273568QuadR07PosXBlock0
import A273568QuadR07PosXBlock1
import A273568QuadR07PosXBlock2
import A273568QuadR07PosXBlock3
import A273568QuadR07PosXBlock4
import A273568QuadR07PosXBlock5
import A273568QuadR07PosXBlock6
import A273568QuadR07PosXBlock7
import A273568QuadR07PosXBlock8
namespace Sun273568.Quad.Face8R07PosX
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done3 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,7,7) (0,1,1) R07PosXExceptions m2 :=
  terminal (B:=R07PosXExceptions) (prev:=m2) (post:=m3) (b:=(8,7,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells3) eq3 sparse3
theorem done4 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,5,5) (0,1,1) R07PosXExceptions m2 :=
  terminal (B:=R07PosXExceptions) (prev:=m2) (post:=m4) (b:=(8,5,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells4) eq4 sparse4
theorem done5 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,7,5) (0,1,1) R07PosXExceptions m2 :=
  terminal (B:=R07PosXExceptions) (prev:=m2) (post:=m5) (b:=(8,7,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells5) eq5 sparse5
theorem done6 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,5,7) (0,1,1) R07PosXExceptions m2 :=
  terminal (B:=R07PosXExceptions) (prev:=m2) (post:=m6) (b:=(8,5,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells6) eq6 sparse6
theorem done2 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,3,3) (0,1,1) R07PosXExceptions m1 :=
  branch (B:=R07PosXExceptions) (prev:=m1) (post:=m2) (b:=(4,3,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells2) eq2 done3 done4 done5 done6
theorem done8 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,3,3) (0,1,1) R07PosXExceptions m7 :=
  terminal (B:=R07PosXExceptions) (prev:=m7) (post:=m8) (b:=(8,3,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells8) eq8 sparse8
theorem done9 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,1,1) (0,1,1) R07PosXExceptions m7 :=
  terminal (B:=R07PosXExceptions) (prev:=m7) (post:=m9) (b:=(8,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells9) eq9 sparse9
theorem done10 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,3,1) (0,1,1) R07PosXExceptions m7 :=
  terminal (B:=R07PosXExceptions) (prev:=m7) (post:=m10) (b:=(8,3,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,1,3) (0,1,1) R07PosXExceptions m7 :=
  terminal (B:=R07PosXExceptions) (prev:=m7) (post:=m11) (b:=(8,1,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells11) eq11 sparse11
theorem done7 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,1,1) (0,1,1) R07PosXExceptions m1 :=
  branch (B:=R07PosXExceptions) (prev:=m1) (post:=m7) (b:=(4,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells7) eq7 done8 done9 done10 done11
theorem done12 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,3,1) (0,1,1) R07PosXExceptions m1 :=
  terminal (B:=R07PosXExceptions) (prev:=m1) (post:=m12) (b:=(4,3,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells12) eq12 sparse12
theorem done14 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,3,7) (0,1,1) R07PosXExceptions m13 :=
  terminal (B:=R07PosXExceptions) (prev:=m13) (post:=m14) (b:=(8,3,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells14) eq14 sparse14
theorem done15 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,1,5) (0,1,1) R07PosXExceptions m13 :=
  terminal (B:=R07PosXExceptions) (prev:=m13) (post:=m15) (b:=(8,1,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells15) eq15 sparse15
theorem done16 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,3,5) (0,1,1) R07PosXExceptions m13 :=
  terminal (B:=R07PosXExceptions) (prev:=m13) (post:=m16) (b:=(8,3,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells16) eq16 sparse16
theorem done17 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,1,7) (0,1,1) R07PosXExceptions m13 :=
  terminal (B:=R07PosXExceptions) (prev:=m13) (post:=m17) (b:=(8,1,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells17) eq17 sparse17
theorem done13 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,1,3) (0,1,1) R07PosXExceptions m1 :=
  branch (B:=R07PosXExceptions) (prev:=m1) (post:=m13) (b:=(4,1,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells13) eq13 done14 done15 done16 done17
theorem done1 : Certified 23 29 dirs23 dirs29 (3,3,5) (2,1,1) (0,1,1) R07PosXExceptions m0 :=
  branch (B:=R07PosXExceptions) (prev:=m0) (post:=m1) (b:=(2,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=((cells1c0 ++ cells1c370) ++ cells1c740)) eq1 done2 done7 done12 done13
theorem done18 : Certified 23 29 dirs23 dirs29 (3,3,5) (2,-1,-1) (0,1,1) R07PosXExceptions m0 :=
  terminal (B:=R07PosXExceptions) (prev:=m0) (post:=m18) (b:=(2,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells18) eq18 sparse18
theorem done20 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,3,-1) (0,1,1) R07PosXExceptions m19 :=
  terminal (B:=R07PosXExceptions) (prev:=m19) (post:=m20) (b:=(4,3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells20) eq20 sparse20
theorem done21 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,1,-3) (0,1,1) R07PosXExceptions m19 :=
  terminal (B:=R07PosXExceptions) (prev:=m19) (post:=m21) (b:=(4,1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells21) eq21 sparse21
theorem done22 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,3,-3) (0,1,1) R07PosXExceptions m19 :=
  terminal (B:=R07PosXExceptions) (prev:=m19) (post:=m22) (b:=(4,3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells22) eq22 sparse22
theorem done23 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,1,-1) (0,1,1) R07PosXExceptions m19 :=
  terminal (B:=R07PosXExceptions) (prev:=m19) (post:=m23) (b:=(4,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells23) eq23 sparse23
theorem done19 : Certified 23 29 dirs23 dirs29 (3,3,5) (2,1,-1) (0,1,1) R07PosXExceptions m0 :=
  branch (B:=R07PosXExceptions) (prev:=m0) (post:=m19) (b:=(2,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells19) eq19 done20 done21 done22 done23
theorem done26 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-1,7) (0,1,1) R07PosXExceptions m25 :=
  terminal (B:=R07PosXExceptions) (prev:=m25) (post:=m26) (b:=(8,-1,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells26) eq26 sparse26
theorem done27 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-3,5) (0,1,1) R07PosXExceptions m25 :=
  terminal (B:=R07PosXExceptions) (prev:=m25) (post:=m27) (b:=(8,-3,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells27) eq27 sparse27
theorem done28 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-1,5) (0,1,1) R07PosXExceptions m25 :=
  terminal (B:=R07PosXExceptions) (prev:=m25) (post:=m28) (b:=(8,-1,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells28) eq28 sparse28
theorem done29 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-3,7) (0,1,1) R07PosXExceptions m25 :=
  terminal (B:=R07PosXExceptions) (prev:=m25) (post:=m29) (b:=(8,-3,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells29) eq29 sparse29
theorem done25 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,-1,3) (0,1,1) R07PosXExceptions m24 :=
  branch (B:=R07PosXExceptions) (prev:=m24) (post:=m25) (b:=(4,-1,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells25) eq25 done26 done27 done28 done29
theorem done31 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-5,3) (0,1,1) R07PosXExceptions m30 :=
  terminal (B:=R07PosXExceptions) (prev:=m30) (post:=m31) (b:=(8,-5,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells31) eq31 sparse31
theorem done32 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-7,1) (0,1,1) R07PosXExceptions m30 :=
  terminal (B:=R07PosXExceptions) (prev:=m30) (post:=m32) (b:=(8,-7,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells32) eq32 sparse32
theorem done33 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-5,1) (0,1,1) R07PosXExceptions m30 :=
  terminal (B:=R07PosXExceptions) (prev:=m30) (post:=m33) (b:=(8,-5,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells33) eq33 sparse33
theorem done34 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-7,3) (0,1,1) R07PosXExceptions m30 :=
  terminal (B:=R07PosXExceptions) (prev:=m30) (post:=m34) (b:=(8,-7,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells34) eq34 sparse34
theorem done30 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,-3,1) (0,1,1) R07PosXExceptions m24 :=
  branch (B:=R07PosXExceptions) (prev:=m24) (post:=m30) (b:=(4,-3,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells30) eq30 done31 done32 done33 done34
theorem done36 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-1,3) (0,1,1) R07PosXExceptions m35 :=
  terminal (B:=R07PosXExceptions) (prev:=m35) (post:=m36) (b:=(8,-1,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells36) eq36 sparse36
theorem done37 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-3,1) (0,1,1) R07PosXExceptions m35 :=
  terminal (B:=R07PosXExceptions) (prev:=m35) (post:=m37) (b:=(8,-3,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells37) eq37 sparse37
theorem done38 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-1,1) (0,1,1) R07PosXExceptions m35 :=
  terminal (B:=R07PosXExceptions) (prev:=m35) (post:=m38) (b:=(8,-1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells38) eq38 sparse38
theorem done39 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-3,3) (0,1,1) R07PosXExceptions m35 :=
  terminal (B:=R07PosXExceptions) (prev:=m35) (post:=m39) (b:=(8,-3,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells39) eq39 sparse39
theorem done35 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,-1,1) (0,1,1) R07PosXExceptions m24 :=
  branch (B:=R07PosXExceptions) (prev:=m24) (post:=m35) (b:=(4,-1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells35) eq35 done36 done37 done38 done39
theorem done41 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-5,7) (0,1,1) R07PosXExceptions m40 :=
  terminal (B:=R07PosXExceptions) (prev:=m40) (post:=m41) (b:=(8,-5,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells41) eq41 sparse41
theorem done42 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-7,5) (0,1,1) R07PosXExceptions m40 :=
  terminal (B:=R07PosXExceptions) (prev:=m40) (post:=m42) (b:=(8,-7,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells42) eq42 sparse42
theorem done43 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-5,5) (0,1,1) R07PosXExceptions m40 :=
  terminal (B:=R07PosXExceptions) (prev:=m40) (post:=m43) (b:=(8,-5,5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells43) eq43 sparse43
theorem done44 : Certified 23 29 dirs23 dirs29 (3,3,5) (8,-7,7) (0,1,1) R07PosXExceptions m40 :=
  terminal (B:=R07PosXExceptions) (prev:=m40) (post:=m44) (b:=(8,-7,7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells44) eq44 sparse44
theorem done40 : Certified 23 29 dirs23 dirs29 (3,3,5) (4,-3,3) (0,1,1) R07PosXExceptions m24 :=
  branch (B:=R07PosXExceptions) (prev:=m24) (post:=m40) (b:=(4,-3,3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells40) eq40 done41 done42 done43 done44
theorem done24 : Certified 23 29 dirs23 dirs29 (3,3,5) (2,-1,1) (0,1,1) R07PosXExceptions m0 :=
  branch (B:=R07PosXExceptions) (prev:=m0) (post:=m24) (b:=(2,-1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=((cells24c0 ++ cells24c370) ++ cells24c740)) eq24 done25 done30 done35 done40
theorem done0 : Certified 23 29 dirs23 dirs29 (3,3,5) (1,0,0) (0,1,1) R07PosXExceptions 0 :=
  branch (B:=R07PosXExceptions) (prev:=0) (post:=m0) (b:=(1,0,0)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,3,5)) (r:=(0,1,1)) (vs:=cells0) eq0 done1 done18 done19 done24
theorem complete : Certified 23 29 dirs23 dirs29 (3,3,5) (1,0,0) (0,1,1) R07PosXExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8R07PosX
