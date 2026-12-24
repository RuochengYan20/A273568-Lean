import A273568QuadR06NegXBlock0
import A273568QuadR06NegXBlock1
namespace Sun273568.Quad.Face8R06NegX
open Sun273568.Field
set_option maxRecDepth 64000
set_option maxHeartbeats 180000000
theorem done1 : Certified 23 29 dirs23 dirs29 (3,0,1) (-2,1,1) (0,1,1) R06NegXExceptions m0 :=
  terminal (B:=R06NegXExceptions) (prev:=m0) (post:=m1) (b:=(-2,1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells1) eq1 sparse1
theorem done3 : Certified 23 29 dirs23 dirs29 (3,0,1) (-4,-1,-1) (0,1,1) R06NegXExceptions m2 :=
  terminal (B:=R06NegXExceptions) (prev:=m2) (post:=m3) (b:=(-4,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells3) eq3 sparse3
theorem done4 : Certified 23 29 dirs23 dirs29 (3,0,1) (-4,-3,-3) (0,1,1) R06NegXExceptions m2 :=
  terminal (B:=R06NegXExceptions) (prev:=m2) (post:=m4) (b:=(-4,-3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells4) eq4 sparse4
theorem done5 : Certified 23 29 dirs23 dirs29 (3,0,1) (-4,-1,-3) (0,1,1) R06NegXExceptions m2 :=
  terminal (B:=R06NegXExceptions) (prev:=m2) (post:=m5) (b:=(-4,-1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells5) eq5 sparse5
theorem done6 : Certified 23 29 dirs23 dirs29 (3,0,1) (-4,-3,-1) (0,1,1) R06NegXExceptions m2 :=
  terminal (B:=R06NegXExceptions) (prev:=m2) (post:=m6) (b:=(-4,-3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells6) eq6 sparse6
theorem done2 : Certified 23 29 dirs23 dirs29 (3,0,1) (-2,-1,-1) (0,1,1) R06NegXExceptions m0 :=
  branch (B:=R06NegXExceptions) (prev:=m0) (post:=m2) (b:=(-2,-1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=((cells2c0 ++ cells2c370) ++ cells2c740)) eq2 done3 done4 done5 done6
theorem done8 : Certified 23 29 dirs23 dirs29 (3,0,1) (-4,3,-1) (0,1,1) R06NegXExceptions m7 :=
  terminal (B:=R06NegXExceptions) (prev:=m7) (post:=m8) (b:=(-4,3,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells8) eq8 sparse8
theorem done9 : Certified 23 29 dirs23 dirs29 (3,0,1) (-4,1,-3) (0,1,1) R06NegXExceptions m7 :=
  terminal (B:=R06NegXExceptions) (prev:=m7) (post:=m9) (b:=(-4,1,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells9) eq9 sparse9
theorem done10 : Certified 23 29 dirs23 dirs29 (3,0,1) (-4,3,-3) (0,1,1) R06NegXExceptions m7 :=
  terminal (B:=R06NegXExceptions) (prev:=m7) (post:=m10) (b:=(-4,3,-3)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells10) eq10 sparse10
theorem done11 : Certified 23 29 dirs23 dirs29 (3,0,1) (-4,1,-1) (0,1,1) R06NegXExceptions m7 :=
  terminal (B:=R06NegXExceptions) (prev:=m7) (post:=m11) (b:=(-4,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells11) eq11 sparse11
theorem done7 : Certified 23 29 dirs23 dirs29 (3,0,1) (-2,1,-1) (0,1,1) R06NegXExceptions m0 :=
  branch (B:=R06NegXExceptions) (prev:=m0) (post:=m7) (b:=(-2,1,-1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=((cells7c0 ++ cells7c370) ++ cells7c740)) eq7 done8 done9 done10 done11
theorem done12 : Certified 23 29 dirs23 dirs29 (3,0,1) (-2,-1,1) (0,1,1) R06NegXExceptions m0 :=
  terminal (B:=R06NegXExceptions) (prev:=m0) (post:=m12) (b:=(-2,-1,1)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells12) eq12 sparse12
theorem done0 : Certified 23 29 dirs23 dirs29 (3,0,1) (-1,0,0) (0,1,1) R06NegXExceptions 0 :=
  branch (B:=R06NegXExceptions) (prev:=0) (post:=m0) (b:=(-1,0,0)) (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(3,0,1)) (r:=(0,1,1)) (vs:=cells0) eq0 done1 done2 done7 done12
theorem complete : Certified 23 29 dirs23 dirs29 (3,0,1) (-1,0,0) (0,1,1) R06NegXExceptions 0 :=
  done0
#print axioms complete
end Sun273568.Quad.Face8R06NegX
