import A273568FieldDefs
namespace Sun273568.Field
def dirs3 : List Vec := [(1,1,1),(1,1,2),(1,2,1),(1,2,2)]
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 12000 in
theorem ok3 : table 3 dirs3 = true := by decide +kernel
end Sun273568.Field
#print axioms Sun273568.Field.ok3
