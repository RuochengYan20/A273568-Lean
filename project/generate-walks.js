'use strict'
// Run beside A273568Cycles.lean and the outputs of A273568-export-edges.js.
const fs=require("node:fs"),assert=require("node:assert/strict")
const read=name=>fs.readFileSync(name,'utf8').trim()
const lean=read('A273568Cycles.lean')
const cs=[...lean.matchAll(/def chunk(\d+) : List Cycle := \[([^\]]+)\]/g)]
const leancs=cs.flatMap(m=>m[2].trim().split(/\r?\n/).map(s=>s.match(/-?\d+/g).join(" ")))
const ids=read('A273568-cycle-data.txt').split(/\r?\n/).map(s=>{
  const [p,D,...v]=s.split(' ')
  return leancs.indexOf([D,...v.slice(0,9),...v.slice(12,18),...v.slice(9,12),v[18]].join(" "))
})
assert(ids.every(i=>i>=0))
const mat=T=>'('+T.map(r=>'('+r.join(',')+')').join(',')+')'
const graphs=read('odd-edges.ndjson').split(/\r?\n/).map(s=>JSON.parse(s))
let pos=0,edges=0,core=0,max=0
for(let [family,{primes,req,k,arcs,circ}] of graphs.entries()){
 const p=primes[k], names=new Map()
 const rows=new Map(arcs.map(([a,b,M])=>[a,[a,b,M]]))
 assert.equal(rows.size,arcs.length)
 function arc(a){
   const [,b,M]=rows.get(a), s=mat(M)
   if(!names.has(s))names.set(s,'m'+family+'x'+names.size)
   return '⟨'+a+','+b+','+names.get(s)+'⟩'
 }
 const blocks=circ.map((ring,i)=>{
  const key=new Set(ring), tails=[]
  for(let j=0;;j++){
   const newer=arcs.filter(([a,b])=>!key.has(a)&&key.has(b)).map(([a])=>a)
   if(!newer.length)break
   max=Math.max(max,j+1)
   for(let n of newer){tails.unshift(n);key.add(n)}
  }
  core+=ring.length;edges+=key.size
  return '  ⟨'+[family,p,ids[pos++],ring[0],'['+ring.map(arc).join(',')+']','['+tails.map(arc).join(',')+']'].join(',')+'⟩'
 })
 let text='import A273568WalkDefs\nnamespace Sun273568.Walk\n'
 for(let [M,name] of names)text+='def '+name+' : Mat := '+M+'\n'
 text+='def family'+family+' : List Component := [\n'+blocks.join(',\n')+']\n'
 text+='set_option maxHeartbeats 15000000 in\nset_option maxRecDepth 10000 in\ntheorem tested'+family+' : family'+family+'.all test = true := by decide +kernel\nend Sun273568.Walk\n#print axioms Sun273568.Walk.tested'+family+'\n'
 fs.writeFileSync('A273568Walk'+family+'.lean',text)
}
assert.equal(pos,515)
assert.equal(edges,graphs.reduce((s,a)=>s+a.arcs.length,0))
console.log({edges,core,incoming:edges-core,components:pos,max})