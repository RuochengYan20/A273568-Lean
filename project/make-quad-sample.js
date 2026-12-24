'use strict'
const fs=require('node:fs')
const [root]=JSON.parse(fs.readFileSync('quad-sample-8.json','utf8'))
const P=24,Q=30
let sets=Array.from({length:P-1},()=>Array.from({length:Q-1},()=>new Set))
let masks=[],leaves=[],count=0
function visit(node,carry){
 const {sel,children,r,y}=node
 let list=carry.concat(sel)
 if(children.length){for(const c of children)visit(c,list);return}
 let m=0n,full=(1<<Q)-1
 for(let t=0;t<24;t++)for(let a=0;a<P;a++){
  const u=r[t*P+a]
  for(let b=0;b<Q;b++){
   if(!(u&(1<<b))){m|=1n<<BigInt(24*(b*P+a)+t);continue}
   for(let c=a+1;c<P;c++){
    const pair=u&r[t*P+c]
    if(!(pair&(1<<b)))continue
    for(let d=b+1;d<Q;d++)if(pair&(1<<d)){
     sets[c-a-1][d-b-1].add(24*(b*P+a)+t);count++
    }
   }
  }
 }
 const k=masks.length
 masks.push('0x'+m.toString(16))
 leaves.push({list,y,k})
}
visit(root,[])
const list=a=>'['+a.join(',')+']'
const tuple=a=>'('+a.map(v=>Array.isArray(v)?tuple(v):v).join(',')+')'
const coef=sets.flat().reduce((s,t)=>s+t.size,0)
const header='namespace Sun273568.Quad\nset_option maxHeartbeats 100000000\nset_option maxRecDepth 64000\n'
const B=list(sets.map(r=>list(r.map(t=>list([...t])))))
const write=(name,text)=>fs.writeFileSync('A273568'+name+'.lean',text)
const footer='end Sun273568.Quad\n'
write('QuadSample','import A273568QuadSparse\n'+header+'def sampleExceptions : Exceptions := '+B+'\n'+
 'def sampleMasks : List Nat := '+list(masks)+'\n'+
 'theorem sample_pass : sampleMasks.all (fun m => sparse 24 30 m sampleExceptions) = true := by decide +kernel\n#print axioms sample_pass\n'+footer)
leaves.sort((a,b)=>b.list.length-a.list.length)
console.log({boxes:masks.length,failures:count,distinct:coef,max:leaves[0].list.length,median:leaves[leaves.length>>1].list.length,min:leaves.at(-1).list.length})
const pick=leaves[0]
// Drop a matrix whenever uncovering its remaining cells creates no new rectangle.
function trim(cells){
 const rows=Array(24*P).fill((1<<Q)-1),active=[]
 for(const c of cells){
  const changed=[]
  for(const u of c.rows)if(rows[u]&c.mask){
   changed.push([u,rows[u]&c.mask]);rows[u]&=~c.mask
  }
  if(changed.length)active.push({c,changed})
 }
 const saved=[]
 for(let i=active.length-1;i>=0;i--){
  let {c,changed}=active[i]
  let keep=false
  for(const [u,m] of changed)rows[u]|=m
  outer:for(const [u,m] of changed){
   const base=u-u%P
   for(let a=base;a<base+P;a++)if(u!==a){
    const y=rows[u]&rows[a]
    if((y&m)&&(y&(y-1))){keep=true;break outer}
   }
  }
  if(keep){
   for(const [u,m] of changed)rows[u]&=~m
   saved.push(c)
  }
 }
 return saved.reverse()
}
const leanCells=trim(pick.list)
console.log('after trimming',leanCells.length)

const entries=leanCells.map(c=>'⟨'+tuple(c.T)+','+c.ds.join(',')+'⟩')
write('QuadLeaf','import A273568QuadSample\nimport A273568Field23\nimport A273568Field29\n'+header+
 'open Sun273568.Field\ndef sampleCells : List Cell := '+list(entries)+'\n'+
 'theorem sample_leaf : verify 23 29 dirs23 dirs29 (0,1,3) '+tuple(pick.y)+' (0,1,1) sampleExceptions 0 (.leaf sampleCells) = true := by decide +kernel\n#print axioms sample_leaf\n'+footer)
console.log('box',pick.y,'index',pick.k)

