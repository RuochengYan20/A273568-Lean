import A273568FieldDefs
namespace Sun273568.Field
def dirs19 : List Vec := [(1,1,13),(1,1,6),(1,13,1),(1,13,18),(1,6,1),(1,6,18),(1,18,13),(1,18,6),(1,3,3),(1,3,16),(1,16,3),(1,16,16),(1,7,8),(1,8,12),(1,11,7),(1,12,11),(1,12,8),(1,8,7),(1,11,12),(1,7,11)]
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 12000 in
theorem ok19 : table 19 dirs19 = true := by decide +kernel
end Sun273568.Field
#print axioms Sun273568.Field.ok19
