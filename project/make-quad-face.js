'use strict'
const fs = require('fs'), assert = require('node:assert/strict')
const [root] = JSON.parse(fs.readFileSync('quad-sample-8.json','utf8'))
const tuple = a => '('+a.join(',')+')'
const hex = n => '0x'+n.toString(16)
function pack(c){
 let v=0n
 c.ds.forEach((a,i)=>{assert(a>=0 && a<=[4,6,24,30][i]);v|=BigInt(a)<<BigInt(5*i)})
 c.T.flat().forEach((a,i)=>{assert(a>=-16384&&a<16384);v|=BigInt(a+16384)<<BigInt(20+15*i)})
 return hex(v)
}
const head='namespace Sun273568.Quad.Face8\nopen Sun273568.Field\nset_option maxRecDepth 64000\nset_option maxHeartbeats 180000000\n'
const end='end Sun273568.Quad.Face8\n'
const output=(name,s)=>{
 const file='A273568'+name+'.lean'
 if(!fs.existsSync(file)||fs.readFileSync(file,'utf8')!==s)fs.writeFileSync(file,s)
}
const joins=[],nodes=[],signs=[[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]]
let total=0,leaves=0
function tree(n,prev,base){
 const id=nodes.length
 const rows=base.slice()
 for(const c of n.sel){
   const [i,j,k,l]=c.ds
   for(let t=0;t<24;t++)if((!i||i===1+t%4)&&(!j||j===1+(t>>2))){
     for(let d=0;d<24;d++)if(!k||k===1+d)rows[t*24+d]&=l?~(1<<(l-1)):0
   }
 }
 let m=0n
 for(let t=0;t<24;t++)for(let d=0;d<24;d++){
   const j=t*24+d
   assert.equal(rows[j],n.r[j])
   for(let e=0;e<30;e++)if(!(rows[j]&(1<<e)))m|=1n<<BigInt(24*(24*e+d)+t)
 }
 const post='m'+id
 const a={id,prev,post,y:tuple(n.y),m:hex(m),data:n.sel.map(pack),leaf:!n.children.length,source:n.sel,base}
 nodes.push(a); total+=a.data.length
 const join=expr=>{
    joins.push('theorem done'+id+' : Certified 23 29 dirs23 dirs29 (0,1,3) '+a.y+' (0,1,1) sampleExceptions '+prev+' :=\n  '+expr+'\n')
    return 'done'+id
 }
 if(a.leaf){leaves++;return join('terminal (B:=sampleExceptions) (prev:='+prev+') (post:='+post+') (b:='+a.y+') (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:=cells'+id+') eq'+id+' sparse'+id)}
 assert.equal(n.children.length,4)
 const proofs=n.children.map((c,i)=>{
   assert.deepEqual(c.y,n.y.map((v,k)=>2*v+(k?signs[i][k]:0)))
   return tree(c,post,rows)
 })
 const vs=a.data.length>700?Array.from({length:Math.ceil(a.data.length/370)},(_,k)=>'cells'+id+'c'+370*k).reduce((a,b)=>'('+a+' ++ '+b+')'):'cells'+id
 return join('branch (B:=sampleExceptions) (prev:='+prev+') (post:='+post+') (b:='+a.y+') (p:=23) (q:=29) (D:=dirs23) (E:=dirs29) (x:=(0,1,3)) (r:=(0,1,1)) (vs:='+vs+') eq'+id+' '+proofs.join(' '))
}
const proof=tree(root,'0',Array(576).fill((1<<30)-1))
output('QuadMasks','import A273568QuadBridge\nimport A273568QuadSample\nimport A273568Field23\nimport A273568Field29\n'+head+
 nodes.map(n=>'def '+n.post+' : Nat := '+n.m+'\n').join('')+end)
const batches=[]
let batch=[],count=0
for(const n of nodes){
 if(count+n.data.length>1200||batch.length>=10){batches.push(batch);count=0;batch=[]}
 batch.push(n);count+=n.data.length
}
if(batch.length)batches.push(batch)
for(const [i,group] of batches.entries()){
 let src='import A273568QuadMasks\n'+(group.some(n=>n.data.length>700)?'import A273568QuadChunk\n':'')+head
 for(const {id,prev,post,y,data,leaf,source,base} of group){
   if(data.length>700){
     const r=base.slice()
     let before=prev
     const tags=[]
     const call='accum 23 29 dirs23 dirs29 (0,1,3) '+y+' (0,1,1) '
     for(let start=0;start<data.length;start+=370){
       const key=id+'c'+start
       tags.push(key)
       const end=Math.min(start+370,data.length)
       for(const c of source.slice(start,end))for(const row of c.rows)r[row]&=~c.mask
       let m=0n
       for(let t=0;t<24;t++)for(let k=0;k<24;k++)for(let l=0;l<30;l++){
         if(!(r[t*24+k]&(1<<l)))m|=1n<<BigInt(24*(24*l+k)+t)
       }
       const after=end===data.length?post:'m'+key
       if(after===post)assert.equal(hex(m),nodes[id].m)
       else src+='def '+after+' : Nat := '+hex(m)+'\n'
       src+='def cells'+key+' : List Nat := ['+data.slice(start,end).join(',')+']\n'
       src+='theorem eq'+key+' : '+before+' ||| '+call+'cells'+key+' = '+after+' := by decide +kernel\n'
       before=after
     }
     const expr=tags.map(k=>'cells'+k).reduce((a,b)=>'('+a+' ++ '+b+')')
     const pf=tags.map(k=>'eq'+k).reduce((a,b)=>'(chain '+a+' '+b+')')
     src+='theorem eq'+id+' : '+prev+' ||| '+call+expr+' = '+post+' := '+pf+'\n'
   }else{
   src+='def cells'+id+' : List Nat := ['+data.join(',')+']\n'
   src+='theorem eq'+id+' : '+prev+' ||| accum 23 29 dirs23 dirs29 (0,1,3) '+y+' (0,1,1) cells'+id+' = '+post+' := by decide +kernel\n'
   }
   if(leaf)src+='theorem sparse'+id+' : sparse 24 30 '+post+' sampleExceptions = true := by decide +kernel\n'
 }
 src+='#print axioms eq'+group[0].id+'\n'
 output('QuadBlock'+i,src+end)
 console.log('QuadBlock'+i,group.map(n=>n.id).join(','),group.reduce((s,n)=>s+n.data.length,0))
}
const patch=fs.readFileSync('A273568QuadPatch.lean','utf8').replaceAll('\r','')
const spec=patch.slice(patch.indexOf('theorem patch'),patch.indexOf('#print axioms'))
 .replace('theorem patch','theorem full_face').replace('(8,-3,-3)','(1,0,0)')
 .replace('  exact verify_sound','  obtain ⟨T, checked⟩ := Face8.complete\n  exact verify_sound')
 .replace('sample_leaf ok','checked ok')
assert(spec.includes('checked ok'))
output('QuadTree',batches.map((_,i)=>'import A273568QuadBlock'+i+'\n').join('')+
 head+
 joins.join('')+'theorem complete : Certified 23 29 dirs23 dirs29 (0,1,3) (1,0,0) (0,1,1) sampleExceptions 0 :=\n  '+proof+'\n#print axioms complete\n'+end)
output('QuadFace','import A273568QuadTree\nimport A273568QuadSparseProof\n'+
 'namespace Sun273568.Quad\nopen Sun273568.Field\nset_option maxHeartbeats 4000000\n'+spec+
 '#print axioms full_face\n#check full_face\nend Sun273568.Quad\n')
console.log({total,leaves,nodes:nodes.length})

