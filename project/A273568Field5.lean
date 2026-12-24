import A273568FieldDefs
namespace Sun273568.Field
def dirs5 : List Vec := [(1,3,0),(1,0,3),(1,0,2),(1,2,0),(0,1,3),(0,1,2)]
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 12000 in
theorem ok5 : table 5 dirs5 = true := by decide +kernel
end Sun273568.Field
#print axioms Sun273568.Field.ok5
