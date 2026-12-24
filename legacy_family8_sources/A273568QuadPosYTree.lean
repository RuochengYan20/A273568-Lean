import A273568QuadPosYBlock0
import A273568QuadPosYBlock1
import A273568QuadPosYBlock2
import A273568QuadPosYBlock3
import A273568QuadPosYBlock4
namespace Sun273568.Quad.Face8PosY
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done1 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,2,1) (1,0,1) PosYExceptions m0 :=
  terminal (B:=PosYExceptions) (prev:=m0) (post:=m1) (b:=(1,2,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells1) eq1 sparse1
theorem done3 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,4,-1) (1,0,1) PosYExceptions m2 :=
  terminal (B:=PosYExceptions) (prev:=m2) (post:=m3) (b:=(3,4,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells3) eq3 sparse3
theorem done4 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,4,-3) (1,0,1) PosYExceptions m2 :=
  terminal (B:=PosYExceptions) (prev:=m2) (post:=m4) (b:=(3,4,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells4) eq4 sparse4
theorem done6 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,8,-5) (1,0,1) PosYExceptions m5 :=
  terminal (B:=PosYExceptions) (prev:=m5) (post:=m6) (b:=(3,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells6) eq6 sparse6
theorem done7 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,8,-7) (1,0,1) PosYExceptions m5 :=
  terminal (B:=PosYExceptions) (prev:=m5) (post:=m7) (b:=(3,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells7) eq7 sparse7
theorem done8 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,8,-7) (1,0,1) PosYExceptions m5 :=
  terminal (B:=PosYExceptions) (prev:=m5) (post:=m8) (b:=(1,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells8) eq8 sparse8
theorem done9 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,8,-5) (1,0,1) PosYExceptions m5 :=
  terminal (B:=PosYExceptions) (prev:=m5) (post:=m9) (b:=(1,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells9) eq9 sparse9
theorem done5 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,4,-3) (1,0,1) PosYExceptions m2 :=
  branch (B:=PosYExceptions) (prev:=m2) (post:=m5) (b:=(1,4,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells5) eq5 done6 done7 done8 done9
theorem done11 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,8,-1) (1,0,1) PosYExceptions m10 :=
  terminal (B:=PosYExceptions) (prev:=m10) (post:=m11) (b:=(3,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells11) eq11 sparse11
theorem done12 : Certified 23 29 dirs23 dirs29 (0,1,3) (3,8,-3) (1,0,1) PosYExceptions m10 :=
  terminal (B:=PosYExceptions) (prev:=m10) (post:=m12) (b:=(3,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells12) eq12 sparse12
theorem done13 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,8,-3) (1,0,1) PosYExceptions m10 :=
  terminal (B:=PosYExceptions) (prev:=m10) (post:=m13) (b:=(1,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells13) eq13 sparse13
theorem done14 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,8,-1) (1,0,1) PosYExceptions m10 :=
  terminal (B:=PosYExceptions) (prev:=m10) (post:=m14) (b:=(1,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells14) eq14 sparse14
theorem done10 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,4,-1) (1,0,1) PosYExceptions m2 :=
  branch (B:=PosYExceptions) (prev:=m2) (post:=m10) (b:=(1,4,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells10) eq10 done11 done12 done13 done14
theorem done2 : Certified 23 29 dirs23 dirs29 (0,1,3) (1,2,-1) (1,0,1) PosYExceptions m0 :=
  branch (B:=PosYExceptions) (prev:=m0) (post:=m2) (b:=(1,2,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells2) eq2 done3 done4 done5 done10
theorem done17 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,8,-1) (1,0,1) PosYExceptions m16 :=
  terminal (B:=PosYExceptions) (prev:=m16) (post:=m17) (b:=(-1,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells17) eq17 sparse17
theorem done18 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,8,-3) (1,0,1) PosYExceptions m16 :=
  terminal (B:=PosYExceptions) (prev:=m16) (post:=m18) (b:=(-1,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells18) eq18 sparse18
theorem done19 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,8,-3) (1,0,1) PosYExceptions m16 :=
  terminal (B:=PosYExceptions) (prev:=m16) (post:=m19) (b:=(-3,8,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells19) eq19 sparse19
theorem done20 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,8,-1) (1,0,1) PosYExceptions m16 :=
  terminal (B:=PosYExceptions) (prev:=m16) (post:=m20) (b:=(-3,8,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells20) eq20 sparse20
theorem done16 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,4,-1) (1,0,1) PosYExceptions m15 :=
  branch (B:=PosYExceptions) (prev:=m15) (post:=m16) (b:=(-1,4,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells16) eq16 done17 done18 done19 done20
theorem done22 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,8,-5) (1,0,1) PosYExceptions m21 :=
  terminal (B:=PosYExceptions) (prev:=m21) (post:=m22) (b:=(-1,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells22) eq22 sparse22
theorem done23 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,8,-7) (1,0,1) PosYExceptions m21 :=
  terminal (B:=PosYExceptions) (prev:=m21) (post:=m23) (b:=(-1,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells23) eq23 sparse23
theorem done24 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,8,-7) (1,0,1) PosYExceptions m21 :=
  terminal (B:=PosYExceptions) (prev:=m21) (post:=m24) (b:=(-3,8,-7)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells24) eq24 sparse24
theorem done25 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,8,-5) (1,0,1) PosYExceptions m21 :=
  terminal (B:=PosYExceptions) (prev:=m21) (post:=m25) (b:=(-3,8,-5)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells25) eq25 sparse25
theorem done21 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,4,-3) (1,0,1) PosYExceptions m15 :=
  branch (B:=PosYExceptions) (prev:=m15) (post:=m21) (b:=(-1,4,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells21) eq21 done22 done23 done24 done25
theorem done26 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,4,-3) (1,0,1) PosYExceptions m15 :=
  terminal (B:=PosYExceptions) (prev:=m15) (post:=m26) (b:=(-3,4,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells26) eq26 sparse26
theorem done27 : Certified 23 29 dirs23 dirs29 (0,1,3) (-3,4,-1) (1,0,1) PosYExceptions m15 :=
  terminal (B:=PosYExceptions) (prev:=m15) (post:=m27) (b:=(-3,4,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells27) eq27 sparse27
theorem done15 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,2,-1) (1,0,1) PosYExceptions m0 :=
  branch (B:=PosYExceptions) (prev:=m0) (post:=m15) (b:=(-1,2,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells15) eq15 done16 done21 done26 done27
theorem done28 : Certified 23 29 dirs23 dirs29 (0,1,3) (-1,2,1) (1,0,1) PosYExceptions m0 :=
  terminal (B:=PosYExceptions) (prev:=m0) (post:=m28) (b:=(-1,2,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells28) eq28 sparse28
theorem done0 : Certified 23 29 dirs23 dirs29 (0,1,3) (0,1,0) (1,0,1) PosYExceptions 0 :=
  branch (B:=PosYExceptions) (prev:=0) (post:=m0) (b:=(0,1,0)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(1,0,1)) (vs:=cells0) eq0 done1 done2 done15 done28
theorem complete : Certified 23 29 dirs23 dirs29 (0,1,3) (0,1,0) (1,0,1) PosYExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8PosY
