import A273568QuadGeoPool1p0
import A273568QuadGeoPool1p1
import A273568QuadGeoPool1p2
import A273568QuadGeoPool1p3
import A273568QuadGeoPool1p4
import A273568QuadGeoPool1p5
import A273568QuadGeoPool1p6
import A273568QuadGeoPool1p7
import A273568QuadGeoPool1p8
import A273568QuadGeoPool1p9
import A273568QuadGeoPool1p10
import A273568QuadGeoPool1p11
import A273568QuadGeoPool1p12
import A273568QuadGeoPool1p13
import A273568QuadGeoPool1p14
import A273568QuadGeoPool1p15
import A273568QuadGeoPool1p16
import A273568QuadGeoPool1p17
import A273568QuadGeoPool1p18
import A273568QuadGeoPool1p19
import A273568QuadGeoPool1p20
import A273568QuadGeoPool1p21
import A273568QuadGeoPool1p22
import A273568QuadGeoPool1p23
import A273568QuadGeoPool1p24
import A273568QuadGeoPool1p25
import A273568QuadGeoPool1p26
import A273568QuadGeoPool1p27
import A273568QuadGeoPool1p28
import A273568QuadGeoPool1p29
import A273568QuadGeoPool1p30
import A273568QuadGeoPool1p31
import A273568QuadGeoPool1p32
import A273568QuadGeoPool1p33
import A273568QuadGeoPool1p34
import A273568QuadGeoPool1p35
import A273568QuadGeoPool1p36
import A273568QuadGeoPool1p37
import A273568QuadGeoPool1p38
import A273568QuadGeoPool1p39
import A273568QuadGeoPool1p40
import A273568QuadGeoPool1p41
import A273568QuadGeoPool1p42
import A273568QuadGeoPool1p43
import A273568QuadGeoPool1p44
import A273568QuadGeoPool1p45
import A273568QuadGeoPool1p46
import A273568QuadGeoPool1p47
import A273568QuadGeoPool1p48
import A273568QuadGeoPool1p49
import A273568QuadGeoPool1p50
import A273568QuadGeoPool1p51
import A273568QuadGeoPool1p52
import A273568QuadGeoPool1p53
import A273568QuadGeoPool1p54
import A273568QuadGeoPool1p55
import A273568QuadGeoPool1p56
import A273568QuadGeoPool1p57
import A273568QuadGeoPool1p58
import A273568QuadGeoPool1p59
import A273568QuadGeoPool1p60
import A273568QuadGeoPool1p61
import A273568QuadGeoPool1p62
import A273568QuadGeoPool1p63

namespace Sun273568.Quad.Geo1
open Sun273568.Quad Sun273568.Field

def pool : BasePool :=
  (.node (.node (.node (.node (.node (.node pool0 pool1) (.node pool2 pool3)) (.node (.node pool4 pool5) (.node pool6 pool7))) (.node (.node (.node pool8 pool9) (.node pool10 pool11)) (.node (.node pool12 pool13) (.node pool14 pool15)))) (.node (.node (.node (.node pool16 pool17) (.node pool18 pool19)) (.node (.node pool20 pool21) (.node pool22 pool23))) (.node (.node (.node pool24 pool25) (.node pool26 pool27)) (.node (.node pool28 pool29) (.node pool30 pool31))))) (.node (.node (.node (.node (.node pool32 pool33) (.node pool34 pool35)) (.node (.node pool36 pool37) (.node pool38 pool39))) (.node (.node (.node pool40 pool41) (.node pool42 pool43)) (.node (.node pool44 pool45) (.node pool46 pool47)))) (.node (.node (.node (.node pool48 pool49) (.node pool50 pool51)) (.node (.node pool52 pool53) (.node pool54 pool55))) (.node (.node (.node pool56 pool57) (.node pool58 pool59)) (.node (.node pool60 pool61) (.node pool62 pool63))))))

theorem pool_ok : poolValid 17 19 dirs17 dirs19 pool = true := by
  simp only [pool, poolValid, pool0_ok, pool1_ok, pool2_ok, pool3_ok, pool4_ok, pool5_ok, pool6_ok, pool7_ok, pool8_ok, pool9_ok, pool10_ok, pool11_ok, pool12_ok, pool13_ok, pool14_ok, pool15_ok, pool16_ok, pool17_ok, pool18_ok, pool19_ok, pool20_ok, pool21_ok, pool22_ok, pool23_ok, pool24_ok, pool25_ok, pool26_ok, pool27_ok, pool28_ok, pool29_ok, pool30_ok, pool31_ok, pool32_ok, pool33_ok, pool34_ok, pool35_ok, pool36_ok, pool37_ok, pool38_ok, pool39_ok, pool40_ok, pool41_ok, pool42_ok, pool43_ok, pool44_ok, pool45_ok, pool46_ok, pool47_ok, pool48_ok, pool49_ok, pool50_ok, pool51_ok, pool52_ok, pool53_ok, pool54_ok, pool55_ok, pool56_ok, pool57_ok, pool58_ok, pool59_ok, pool60_ok, pool61_ok, pool62_ok, pool63_ok, Bool.and_self]

end Sun273568.Quad.Geo1
