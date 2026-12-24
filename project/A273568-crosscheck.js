// Run with Node in the folder containing the Lean modules and the two text tables.
const fs=require("node:fs"),assert=require("node:assert/strict")
const read=name=>fs.readFileSync(name,"utf8").trim()
const lean=read("A273568Witnesses.lean")+"\n"+read("A273568Cycles.lean")
const table=name=>read(name).split(/\r?\n/).map(x=>x.split(/\s+/).map(BigInt))
const rec=table("A273568-witnesses.txt")
const xs=[...lean.matchAll(/def pack(\d+) : List Nat := \[([^\]]+)\]/g)]
const blocks=lean.match(/def records : List Nat := \[([^\]]+)\]/)[1].split(',')
assert.deepEqual(blocks,xs.map(m=>"pack"+m[1]))
const ns=xs.flatMap(m=>m[2].split(',').map(BigInt))
assert.equal(ns.length,27313)
assert.equal(rec.length,ns.length)
for(let i=0;i<ns.length;i++){
  const k=ns[i], mask=1048575n
  const t=[k>>89n,((k>>68n)&2097151n)-1048576n,(k>>48n)&mask,(k>>28n)&mask,(k>>8n)&mask,k&255n]
  assert.deepEqual(t,rec[i])
  const [n,w,x,y,z,m]=t
  assert.equal(w*w+x*x+y*y+z*z,n)
  assert.equal(w+x+2n*y-4n*z,2n*m**3n)
  assert.ok(i===0 || n>rec[i-1][0])
}
console.log(ns.length,"distinct even exception records match the input, in order")
const cycles=table("A273568-cycle-data.txt")
assert.equal(cycles.length,515)
const raw=new Set(cycles.map(([p,D,...v])=>[D,...v.slice(0,9),...v.slice(12,18),...v.slice(9,12),v[18]].join(" ")))
const cs=[...lean.matchAll(/def chunk(\d+) : List Cycle := \[([^\]]+)\]/g)]
const list=lean.match(/def cycles : List Cycle := \[([^\]]+)\]/)[1].split(',')
assert.deepEqual(list,cs.map(m=>"chunk"+m[1]))
const leancs=cs.flatMap(m=>m[2].trim().split(/\r?\n/).map(s=>s.match(/-?\d+/g).join(" ")))
assert.deepEqual([...raw].sort(),leancs.sort())
console.log(cycles.length,"cycle records correspond to",leancs.length,"distinct Lean certificates")
assert.ok(!/\b(sorry|admit|native_decide|sorryAx)\b/.test(lean))
console.log("No proof placeholders or native_decide in the two certificate modules")
