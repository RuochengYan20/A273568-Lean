'use strict'
const fs=require('node:fs'),assert=require('node:assert/strict')
const src=fs.readFileSync('verify-quads.js','utf8')
const geom=src.slice(0,src.indexOf(' const geom=secs(t0)'))
  .replace('of reps.entries()', 'of reps.slice(0,1).entries()')
const {S,P,Q,leaves,used,x}=new Function('require',geom+
 ' return {S,P,Q,leaves,used,x:reps[0]}\n}\nreturn run([8,23,29],false)')(require)
assert.deepEqual(x,[0,1,3])
const A=Array.from({length:P-1},()=>Array.from({length:Q-1},()=>[]))
for(const n of S){
 let t=n%24,v=(n-t)/24
 const f=v%P,d=Math.floor(v/P)%P,g=Math.floor(v/(P*P))%Q,e=Math.floor(v/(P*P*Q))
 assert(f>d&&g>e&&e<Q)
 A[f-d-1][g-e-1].push(t+24*(d+P*e))
}
for(const row of A)for(const bucket of row)bucket.sort((a,b)=>a-b)
const first=JSON.parse(fs.readFileSync('A273568QuadSample.lean','utf8').match(/sampleExceptions : Exceptions := (.*)/)[1])
for(const [i,row] of first.entries())for(const [j,items] of row.entries())
 for(const t of items)assert(A[i][j].includes(t))
console.log({family:8,x,leaves,used,single:first.flat(2).length,combined:S.size})
fs.writeFileSync('A273568QuadUnion.lean',
 'import A273568QuadSparse\nnamespace Sun273568.Quad\nset_option maxHeartbeats 90000000\nset_option maxRecDepth 64000\n'+
 'def union8 : Exceptions := '+JSON.stringify(A)+'\nend Sun273568.Quad\n')

