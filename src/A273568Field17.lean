import A273568FieldDefs
namespace Sun273568.Field
def dirs17 : List Vec := [(1,13,0),(1,0,13),(1,0,4),(1,4,0),(1,12,12),(1,12,5),(1,5,12),(1,5,5),(1,10,1),(1,10,16),(1,1,10),(1,1,7),(1,16,10),(1,16,7),(1,7,1),(1,7,16),(0,1,13),(0,1,4)]
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 12000 in
theorem ok17 : table 17 dirs17 = true := by decide +kernel
end Sun273568.Field
#print axioms Sun273568.Field.ok17
