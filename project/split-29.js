'use strict'
// Partition the last first-round removal list without changing its order.
const fs = require('node:fs'), assert = require('node:assert/strict')
const file = 'A273568Prune29r0x11.lean'
const src = fs.readFileSync(file,'utf8')
const m = src.match(/^def r0x11 : List Cut := \[(.*)\]$/m)
assert(m,'run generate-pruning.js 29 first')
const cuts = m[1].match(/⟨[^⟩]*⟩/g)
assert.equal(cuts.join(','),m[1])
const prefix=src.slice(0,src.indexOf('def r0x11'))
let text=prefix+
 'theorem removed_append29 (M : Layer) (x : Vec) (a b : List Cut) :\n'+
 '    removed M x (a ++ b) = removed M x a ||| removed M x b := by\n'+
 '  induction a with\n'+
 '  | nil => simp [removed]\n'+
 '  | cons c a ih => simp only [List.cons_append,removed,ih,Nat.or_assoc]\n\n'
const names=[]
for(let i=0;i<cuts.length;i+=480){
 const part=cuts.slice(i,i+480), name='part29_'+i
 names.push(name)
 const mask=part.reduce((n,c)=>n|(1n<<BigInt(c.match(/^⟨(\d+),/)[1])),0n)
 text+='def '+name+' : List Cut := ['+part.join(',')+']\n'
 text+='def bits_'+name+' : Nat := 0x'+mask.toString(16)+'\n'
 text+='theorem ok_'+name+' : removed layer0 (5,3,3) '+name+' = bits_'+name+' := by decide +kernel\n'
}
text+='def r0x11 : List Cut := '+names.join(' ++ ')+'\n'
text+='theorem okr0x11 : validRow layer0 layer1 (5,3,3) r0x11 = true := by\n'
text+='  simp only [validRow,r0x11,removed_append29,'+names.map(n=>'ok_'+n).join(',')+']\n'
text+='  decide +kernel\n#print axioms okr0x11\nend Sun273568.Prune29\n'
assert.equal(text.match(/⟨[^⟩]*⟩/g).join(','),m[1])
fs.writeFileSync(file,text)
console.log(cuts.length,'unchanged removals in',names.length,'parts')

