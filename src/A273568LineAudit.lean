import A273568Twins
namespace Sun273568.Lines
open Mark Twins Walk

abbrev Bundle := List (Int × Vec)
abbrev Part := Nat × Nat × Nat × List Vec

def tagged (a : Part) : Bundle := a.2.2.2.map (fun d => ((a.1:Int),d))

def ordered : List Part → Bundle → Bool
  | [], l => l.isEmpty
  | a::tail, l =>
    let k := a.2.2.1
    let front := l.take k
    front.length == k && front.reverse.isSublist (tagged a) && ordered tail (l.drop k)

def audit (b : Book) (states : List Component) : Bool :=
  (keys states).all fun i =>
    let a := Mark.decode b i
    book0.reps.contains a.x && b.dirs.contains a.back && ordered b.other a.lines

set_option maxHeartbeats 60000000
set_option maxRecDepth 30000
theorem ok0 : audit book0 family0 = true := by decide +kernel
theorem ok1 : audit book1 family1 = true := by decide +kernel
theorem ok2 : audit book2 family2 = true := by decide +kernel
theorem ok3 : audit book3 family3 = true := by decide +kernel
theorem ok4 : audit book4 family4 = true := by decide +kernel
theorem ok5 : audit book5 family5 = true := by decide +kernel
theorem ok6 : audit book6 family6 = true := by decide +kernel
theorem ok7 : audit book7 family7 = true := by decide +kernel
theorem ok8 : audit book8 family8 = true := by decide +kernel
theorem ok9 : audit book9 family9 = true := by decide +kernel
end Sun273568.Lines
#print axioms Sun273568.Lines.ok0
#print axioms Sun273568.Lines.ok1
#print axioms Sun273568.Lines.ok2
#print axioms Sun273568.Lines.ok3
#print axioms Sun273568.Lines.ok4
#print axioms Sun273568.Lines.ok5
#print axioms Sun273568.Lines.ok6
#print axioms Sun273568.Lines.ok7
#print axioms Sun273568.Lines.ok8
#print axioms Sun273568.Lines.ok9

