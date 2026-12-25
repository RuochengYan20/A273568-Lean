import A273568PanelProof
import A273568Probe73
import A273568Panelg73x0x0
import A273568Panelg73x0x1
import A273568Panelg73x0x2
import A273568Panelg73x0x3
import A273568Panelg73x0x4
import A273568Panelg73x1x0
import A273568Panelg73x1x1
import A273568Panelg73x1x2
import A273568Panelg73x1x3
import A273568Panelg73x1x4
import A273568Probe79
import A273568Panelg79x0x0
import A273568Panelg79x0x1
import A273568Panelg79x0x2
import A273568Panelg79x0x3
import A273568Panelg79x0x4
import A273568Panelg79x1x0
import A273568Panelg79x1x1
import A273568Panelg79x1x2
import A273568Panelg79x1x3
import A273568Panelg79x1x4
import A273568Probe83
import A273568Panelg83x0x0
import A273568Panelg83x0x1
import A273568Panelg83x0x2
import A273568Panelg83x0x3
import A273568Panelg83x0x4
import A273568Panelg83x1x0
import A273568Panelg83x1x1
import A273568Panelg83x1x2
import A273568Panelg83x1x3
import A273568Panelg83x1x4
import A273568Probe137
import A273568Panelg137x0x0
import A273568Panelg137x0x1
import A273568Panelg137x0x2
import A273568Panelg137x0x3
import A273568Panelg137x0x4
import A273568Panelg137x1x0
import A273568Panelg137x1x1
import A273568Panelg137x1x2
import A273568Panelg137x1x3
import A273568Panelg137x1x4
namespace Sun273568.Panels
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

theorem done73 : Complete 73 := by
  refine conclude (D:=ds73) (by rfl) (by decide) (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (gives (by decide) proof73) ?_
  intro s x hx b r hr
  simp only [Geo.labels,List.mem_cons,List.not_mem_nil,or_false] at hx
  cases s <;> rcases hx with rfl|rfl|rfl|rfl|rfl
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x0x0f0,okg73x0x0f0⟩
    · exact ⟨g73x0x0f1,okg73x0x0f1⟩
    · exact ⟨g73x0x0f2,okg73x0x0f2⟩
    · exact ⟨g73x0x0f3,okg73x0x0f3⟩
    · exact ⟨g73x0x0f4,okg73x0x0f4⟩
    · exact ⟨g73x0x0f5,okg73x0x0f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x0x1f0,okg73x0x1f0⟩
    · exact ⟨g73x0x1f1,okg73x0x1f1⟩
    · exact ⟨g73x0x1f2,okg73x0x1f2⟩
    · exact ⟨g73x0x1f3,okg73x0x1f3⟩
    · exact ⟨g73x0x1f4,okg73x0x1f4⟩
    · exact ⟨g73x0x1f5,okg73x0x1f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x0x2f0,okg73x0x2f0⟩
    · exact ⟨g73x0x2f1,okg73x0x2f1⟩
    · exact ⟨g73x0x2f2,okg73x0x2f2⟩
    · exact ⟨g73x0x2f3,okg73x0x2f3⟩
    · exact ⟨g73x0x2f4,okg73x0x2f4⟩
    · exact ⟨g73x0x2f5,okg73x0x2f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x0x3f0,okg73x0x3f0⟩
    · exact ⟨g73x0x3f1,okg73x0x3f1⟩
    · exact ⟨g73x0x3f2,okg73x0x3f2⟩
    · exact ⟨g73x0x3f3,okg73x0x3f3⟩
    · exact ⟨g73x0x3f4,okg73x0x3f4⟩
    · exact ⟨g73x0x3f5,okg73x0x3f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x0x4f0,okg73x0x4f0⟩
    · exact ⟨g73x0x4f1,okg73x0x4f1⟩
    · exact ⟨g73x0x4f2,okg73x0x4f2⟩
    · exact ⟨g73x0x4f3,okg73x0x4f3⟩
    · exact ⟨g73x0x4f4,okg73x0x4f4⟩
    · exact ⟨g73x0x4f5,okg73x0x4f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x1x0f0,okg73x1x0f0⟩
    · exact ⟨g73x1x0f1,okg73x1x0f1⟩
    · exact ⟨g73x1x0f2,okg73x1x0f2⟩
    · exact ⟨g73x1x0f3,okg73x1x0f3⟩
    · exact ⟨g73x1x0f4,okg73x1x0f4⟩
    · exact ⟨g73x1x0f5,okg73x1x0f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x1x1f0,okg73x1x1f0⟩
    · exact ⟨g73x1x1f1,okg73x1x1f1⟩
    · exact ⟨g73x1x1f2,okg73x1x1f2⟩
    · exact ⟨g73x1x1f3,okg73x1x1f3⟩
    · exact ⟨g73x1x1f4,okg73x1x1f4⟩
    · exact ⟨g73x1x1f5,okg73x1x1f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x1x2f0,okg73x1x2f0⟩
    · exact ⟨g73x1x2f1,okg73x1x2f1⟩
    · exact ⟨g73x1x2f2,okg73x1x2f2⟩
    · exact ⟨g73x1x2f3,okg73x1x2f3⟩
    · exact ⟨g73x1x2f4,okg73x1x2f4⟩
    · exact ⟨g73x1x2f5,okg73x1x2f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x1x3f0,okg73x1x3f0⟩
    · exact ⟨g73x1x3f1,okg73x1x3f1⟩
    · exact ⟨g73x1x3f2,okg73x1x3f2⟩
    · exact ⟨g73x1x3f3,okg73x1x3f3⟩
    · exact ⟨g73x1x3f4,okg73x1x3f4⟩
    · exact ⟨g73x1x3f5,okg73x1x3f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g73x1x4f0,okg73x1x4f0⟩
    · exact ⟨g73x1x4f1,okg73x1x4f1⟩
    · exact ⟨g73x1x4f2,okg73x1x4f2⟩
    · exact ⟨g73x1x4f3,okg73x1x4f3⟩
    · exact ⟨g73x1x4f4,okg73x1x4f4⟩
    · exact ⟨g73x1x4f5,okg73x1x4f5⟩

theorem done79 : Complete 79 := by
  refine conclude (D:=ds79) (by rfl) (by decide) (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (gives (by decide) proof79) ?_
  intro s x hx b r hr
  simp only [Geo.labels,List.mem_cons,List.not_mem_nil,or_false] at hx
  cases s <;> rcases hx with rfl|rfl|rfl|rfl|rfl
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x0x0f0,okg79x0x0f0⟩
    · exact ⟨g79x0x0f1,okg79x0x0f1⟩
    · exact ⟨g79x0x0f2,okg79x0x0f2⟩
    · exact ⟨g79x0x0f3,okg79x0x0f3⟩
    · exact ⟨g79x0x0f4,okg79x0x0f4⟩
    · exact ⟨g79x0x0f5,okg79x0x0f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x0x1f0,okg79x0x1f0⟩
    · exact ⟨g79x0x1f1,okg79x0x1f1⟩
    · exact ⟨g79x0x1f2,okg79x0x1f2⟩
    · exact ⟨g79x0x1f3,okg79x0x1f3⟩
    · exact ⟨g79x0x1f4,okg79x0x1f4⟩
    · exact ⟨g79x0x1f5,okg79x0x1f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x0x2f0,okg79x0x2f0⟩
    · exact ⟨g79x0x2f1,okg79x0x2f1⟩
    · exact ⟨g79x0x2f2,okg79x0x2f2⟩
    · exact ⟨g79x0x2f3,okg79x0x2f3⟩
    · exact ⟨g79x0x2f4,okg79x0x2f4⟩
    · exact ⟨g79x0x2f5,okg79x0x2f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x0x3f0,okg79x0x3f0⟩
    · exact ⟨g79x0x3f1,okg79x0x3f1⟩
    · exact ⟨g79x0x3f2,okg79x0x3f2⟩
    · exact ⟨g79x0x3f3,okg79x0x3f3⟩
    · exact ⟨g79x0x3f4,okg79x0x3f4⟩
    · exact ⟨g79x0x3f5,okg79x0x3f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x0x4f0,okg79x0x4f0⟩
    · exact ⟨g79x0x4f1,okg79x0x4f1⟩
    · exact ⟨g79x0x4f2,okg79x0x4f2⟩
    · exact ⟨g79x0x4f3,okg79x0x4f3⟩
    · exact ⟨g79x0x4f4,okg79x0x4f4⟩
    · exact ⟨g79x0x4f5,okg79x0x4f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x1x0f0,okg79x1x0f0⟩
    · exact ⟨g79x1x0f1,okg79x1x0f1⟩
    · exact ⟨g79x1x0f2,okg79x1x0f2⟩
    · exact ⟨g79x1x0f3,okg79x1x0f3⟩
    · exact ⟨g79x1x0f4,okg79x1x0f4⟩
    · exact ⟨g79x1x0f5,okg79x1x0f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x1x1f0,okg79x1x1f0⟩
    · exact ⟨g79x1x1f1,okg79x1x1f1⟩
    · exact ⟨g79x1x1f2,okg79x1x1f2⟩
    · exact ⟨g79x1x1f3,okg79x1x1f3⟩
    · exact ⟨g79x1x1f4,okg79x1x1f4⟩
    · exact ⟨g79x1x1f5,okg79x1x1f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x1x2f0,okg79x1x2f0⟩
    · exact ⟨g79x1x2f1,okg79x1x2f1⟩
    · exact ⟨g79x1x2f2,okg79x1x2f2⟩
    · exact ⟨g79x1x2f3,okg79x1x2f3⟩
    · exact ⟨g79x1x2f4,okg79x1x2f4⟩
    · exact ⟨g79x1x2f5,okg79x1x2f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x1x3f0,okg79x1x3f0⟩
    · exact ⟨g79x1x3f1,okg79x1x3f1⟩
    · exact ⟨g79x1x3f2,okg79x1x3f2⟩
    · exact ⟨g79x1x3f3,okg79x1x3f3⟩
    · exact ⟨g79x1x3f4,okg79x1x3f4⟩
    · exact ⟨g79x1x3f5,okg79x1x3f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g79x1x4f0,okg79x1x4f0⟩
    · exact ⟨g79x1x4f1,okg79x1x4f1⟩
    · exact ⟨g79x1x4f2,okg79x1x4f2⟩
    · exact ⟨g79x1x4f3,okg79x1x4f3⟩
    · exact ⟨g79x1x4f4,okg79x1x4f4⟩
    · exact ⟨g79x1x4f5,okg79x1x4f5⟩

theorem done83 : Complete 83 := by
  refine conclude (D:=ds83) (by rfl) (by decide) (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (gives (by decide) proof83) ?_
  intro s x hx b r hr
  simp only [Geo.labels,List.mem_cons,List.not_mem_nil,or_false] at hx
  cases s <;> rcases hx with rfl|rfl|rfl|rfl|rfl
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x0x0f0,okg83x0x0f0⟩
    · exact ⟨g83x0x0f1,okg83x0x0f1⟩
    · exact ⟨g83x0x0f2,okg83x0x0f2⟩
    · exact ⟨g83x0x0f3,okg83x0x0f3⟩
    · exact ⟨g83x0x0f4,okg83x0x0f4⟩
    · exact ⟨g83x0x0f5,okg83x0x0f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x0x1f0,okg83x0x1f0⟩
    · exact ⟨g83x0x1f1,okg83x0x1f1⟩
    · exact ⟨g83x0x1f2,okg83x0x1f2⟩
    · exact ⟨g83x0x1f3,okg83x0x1f3⟩
    · exact ⟨g83x0x1f4,okg83x0x1f4⟩
    · exact ⟨g83x0x1f5,okg83x0x1f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x0x2f0,okg83x0x2f0⟩
    · exact ⟨g83x0x2f1,okg83x0x2f1⟩
    · exact ⟨g83x0x2f2,okg83x0x2f2⟩
    · exact ⟨g83x0x2f3,okg83x0x2f3⟩
    · exact ⟨g83x0x2f4,okg83x0x2f4⟩
    · exact ⟨g83x0x2f5,okg83x0x2f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x0x3f0,okg83x0x3f0⟩
    · exact ⟨g83x0x3f1,okg83x0x3f1⟩
    · exact ⟨g83x0x3f2,okg83x0x3f2⟩
    · exact ⟨g83x0x3f3,okg83x0x3f3⟩
    · exact ⟨g83x0x3f4,okg83x0x3f4⟩
    · exact ⟨g83x0x3f5,okg83x0x3f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x0x4f0,okg83x0x4f0⟩
    · exact ⟨g83x0x4f1,okg83x0x4f1⟩
    · exact ⟨g83x0x4f2,okg83x0x4f2⟩
    · exact ⟨g83x0x4f3,okg83x0x4f3⟩
    · exact ⟨g83x0x4f4,okg83x0x4f4⟩
    · exact ⟨g83x0x4f5,okg83x0x4f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x1x0f0,okg83x1x0f0⟩
    · exact ⟨g83x1x0f1,okg83x1x0f1⟩
    · exact ⟨g83x1x0f2,okg83x1x0f2⟩
    · exact ⟨g83x1x0f3,okg83x1x0f3⟩
    · exact ⟨g83x1x0f4,okg83x1x0f4⟩
    · exact ⟨g83x1x0f5,okg83x1x0f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x1x1f0,okg83x1x1f0⟩
    · exact ⟨g83x1x1f1,okg83x1x1f1⟩
    · exact ⟨g83x1x1f2,okg83x1x1f2⟩
    · exact ⟨g83x1x1f3,okg83x1x1f3⟩
    · exact ⟨g83x1x1f4,okg83x1x1f4⟩
    · exact ⟨g83x1x1f5,okg83x1x1f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x1x2f0,okg83x1x2f0⟩
    · exact ⟨g83x1x2f1,okg83x1x2f1⟩
    · exact ⟨g83x1x2f2,okg83x1x2f2⟩
    · exact ⟨g83x1x2f3,okg83x1x2f3⟩
    · exact ⟨g83x1x2f4,okg83x1x2f4⟩
    · exact ⟨g83x1x2f5,okg83x1x2f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x1x3f0,okg83x1x3f0⟩
    · exact ⟨g83x1x3f1,okg83x1x3f1⟩
    · exact ⟨g83x1x3f2,okg83x1x3f2⟩
    · exact ⟨g83x1x3f3,okg83x1x3f3⟩
    · exact ⟨g83x1x3f4,okg83x1x3f4⟩
    · exact ⟨g83x1x3f5,okg83x1x3f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g83x1x4f0,okg83x1x4f0⟩
    · exact ⟨g83x1x4f1,okg83x1x4f1⟩
    · exact ⟨g83x1x4f2,okg83x1x4f2⟩
    · exact ⟨g83x1x4f3,okg83x1x4f3⟩
    · exact ⟨g83x1x4f4,okg83x1x4f4⟩
    · exact ⟨g83x1x4f5,okg83x1x4f5⟩

theorem done137 : Complete 137 := by
  refine conclude (D:=ds137) (by rfl) (by decide) (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (gives (by decide) proof137) ?_
  intro s x hx b r hr
  simp only [Geo.labels,List.mem_cons,List.not_mem_nil,or_false] at hx
  cases s <;> rcases hx with rfl|rfl|rfl|rfl|rfl
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x0x0f0,okg137x0x0f0⟩
    · exact ⟨g137x0x0f1,okg137x0x0f1⟩
    · exact ⟨g137x0x0f2,okg137x0x0f2⟩
    · exact ⟨g137x0x0f3,okg137x0x0f3⟩
    · exact ⟨g137x0x0f4,okg137x0x0f4⟩
    · exact ⟨g137x0x0f5,okg137x0x0f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x0x1f0,okg137x0x1f0⟩
    · exact ⟨g137x0x1f1,okg137x0x1f1⟩
    · exact ⟨g137x0x1f2,okg137x0x1f2⟩
    · exact ⟨g137x0x1f3,okg137x0x1f3⟩
    · exact ⟨g137x0x1f4,okg137x0x1f4⟩
    · exact ⟨g137x0x1f5,okg137x0x1f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x0x2f0,okg137x0x2f0⟩
    · exact ⟨g137x0x2f1,okg137x0x2f1⟩
    · exact ⟨g137x0x2f2,okg137x0x2f2⟩
    · exact ⟨g137x0x2f3,okg137x0x2f3⟩
    · exact ⟨g137x0x2f4,okg137x0x2f4⟩
    · exact ⟨g137x0x2f5,okg137x0x2f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x0x3f0,okg137x0x3f0⟩
    · exact ⟨g137x0x3f1,okg137x0x3f1⟩
    · exact ⟨g137x0x3f2,okg137x0x3f2⟩
    · exact ⟨g137x0x3f3,okg137x0x3f3⟩
    · exact ⟨g137x0x3f4,okg137x0x3f4⟩
    · exact ⟨g137x0x3f5,okg137x0x3f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x0x4f0,okg137x0x4f0⟩
    · exact ⟨g137x0x4f1,okg137x0x4f1⟩
    · exact ⟨g137x0x4f2,okg137x0x4f2⟩
    · exact ⟨g137x0x4f3,okg137x0x4f3⟩
    · exact ⟨g137x0x4f4,okg137x0x4f4⟩
    · exact ⟨g137x0x4f5,okg137x0x4f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x1x0f0,okg137x1x0f0⟩
    · exact ⟨g137x1x0f1,okg137x1x0f1⟩
    · exact ⟨g137x1x0f2,okg137x1x0f2⟩
    · exact ⟨g137x1x0f3,okg137x1x0f3⟩
    · exact ⟨g137x1x0f4,okg137x1x0f4⟩
    · exact ⟨g137x1x0f5,okg137x1x0f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x1x1f0,okg137x1x1f0⟩
    · exact ⟨g137x1x1f1,okg137x1x1f1⟩
    · exact ⟨g137x1x1f2,okg137x1x1f2⟩
    · exact ⟨g137x1x1f3,okg137x1x1f3⟩
    · exact ⟨g137x1x1f4,okg137x1x1f4⟩
    · exact ⟨g137x1x1f5,okg137x1x1f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x1x2f0,okg137x1x2f0⟩
    · exact ⟨g137x1x2f1,okg137x1x2f1⟩
    · exact ⟨g137x1x2f2,okg137x1x2f2⟩
    · exact ⟨g137x1x2f3,okg137x1x2f3⟩
    · exact ⟨g137x1x2f4,okg137x1x2f4⟩
    · exact ⟨g137x1x2f5,okg137x1x2f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x1x3f0,okg137x1x3f0⟩
    · exact ⟨g137x1x3f1,okg137x1x3f1⟩
    · exact ⟨g137x1x3f2,okg137x1x3f2⟩
    · exact ⟨g137x1x3f3,okg137x1x3f3⟩
    · exact ⟨g137x1x3f4,okg137x1x3f4⟩
    · exact ⟨g137x1x3f5,okg137x1x3f5⟩
  · rcases hr with ⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩|⟨rfl|rfl,rfl⟩
    · exact ⟨g137x1x4f0,okg137x1x4f0⟩
    · exact ⟨g137x1x4f1,okg137x1x4f1⟩
    · exact ⟨g137x1x4f2,okg137x1x4f2⟩
    · exact ⟨g137x1x4f3,okg137x1x4f3⟩
    · exact ⟨g137x1x4f4,okg137x1x4f4⟩
    · exact ⟨g137x1x4f5,okg137x1x4f5⟩

end Sun273568.Panels
#print axioms Sun273568.Panels.done73
#print axioms Sun273568.Panels.done79
#print axioms Sun273568.Panels.done83
#print axioms Sun273568.Panels.done137
