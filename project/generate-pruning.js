const prime=Number(process.argv[2])
const expected=({19:63,23:57,29:51})[prime]
if(!expected) throw Error('Expected one of 19, 23 or 29')
// Input certificates are untrusted. Every step is checked by Lean.
const fs=require('fs')
const src=fs.readFileSync('A273568-export-edges.js','utf8')
const core=src.slice(src.indexOf('const check'),src.indexOf('// Multi-prime'))
const {check,key,rotations,labels,permutations,I,tr,mul,mm,inv,mod,sc}=new Function(core+';return {check,key,rotations,labels,permutations,I,tr,mul,mm,inv,mod,sc}')()
const tup=a=>'('+a.map(v=>Array.isArray(v)?tup(v):v).join(',')+')'
const list=a=>'['+a.join(',')+']'
const hex=n=>'0x'+n.toString(16)
const {reps}=labels(1,true)
const P=[3,5,prime],R=P.map(rotations)
const pairs=P.map(p=>{
 const l=[]
 for(let i=p-1;i>=0;i--)for(let j=p;j>i;j--)l.push([i,j])
 return l
})
const raw=reps.map((x,i)=>{
 const text=fs.readFileSync('A273568Tripleq'+prime+'x'+i+'.lean','utf8')
 const misses=[...text.matchAll(/\|\|\| (0x[0-9a-f]+)\) = /g)].map(m=>BigInt(m[1]))
 check(misses.length===6)
 return misses.reduce((a,b)=>a|b,0n)
})
const lookup=new Map()
for(const [i,v] of reps.entries())for(const A of permutations.filter(A=>A[0][0]))lookup.set(mod(mul(tr(A),v),11).join(),[i,A])
const steps=reps.map((x,i)=>P.map((q,k)=>R[k].R.map(A=>{
 const [j,B]=lookup.get(mod(sc(mul(A,x),inv(q,11)),11).join())
 const M=mm(B,A),cols=tr(M),h=cols.findIndex(a=>a.some(n=>n%q))
 const b=R[k].keys.indexOf(key(cols[h],q))
 const c=sc(I[h],inv(cols[h].find(a=>a%q),q))
 check(b>=0&&mod(mul(M,c),q).join()===R[k].dirs[b].join())
 const img=P.map((p,l)=>l===k?null:R[l].dirs.map(d=>R[l].keys.indexOf(key(mul(M,d),p))))
 return {j,M,c,b,img}
})))
const encode=digits=>digits.reduce((s,d,l)=>{
 const id=pairs[l].findIndex(([a,b])=>d.includes(a)&&d.includes(b))
 check(id>=0)
 return s*pairs[l].length+id
},0)
const w=pairs[2].length
const decode=n=>[pairs[0][Math.floor(n/(15*w))],pairs[1][Math.floor(n/w)%15],pairs[2][n%w]]
function drop(old,i,n){
 const digits=decode(n)
 for(let k=0;k<3;k++)for(let a of digits[k]){
  const {j,M,c,b,img}=steps[i][k][a]
  const after=digits.map((d,l)=>l===k?[]:d.map(u=>img[l][u]))
  let targets=[],good=true
  for(let t=0;t<R[k].dirs.length;t++){
   if(t===b){targets.push(0);continue}
   after[k]=[t,b]
   const v=encode(after)
   if((old[j]>>BigInt(v))&1n){good=false;break}
   targets.push(v)
  }
  if(!good)continue
  const K=after.flatMap((d,l)=>l===k?[]:d.map(u=>tup([P[l],R[l].dirs[u]])))
  return '⟨'+[n,P[k],tup(reps[j]),list(K),tup(R[k].dirs[a]),tup(R[k].dirs[b]),tup(c),tup(M),list(targets)].join(',')+'⟩'
 }
}
function visit(mask,f){
 for(let n=0;mask;n++,mask>>=1n)if(mask&1n)f(n)
}
const layers=[raw],cuts=[]
for(let r=0;;r++){
 const old=layers[r],next=old.slice(),rows=old.map(()=>[])
 old.forEach((m,i)=>visit(m,n=>{
  const u=drop(old,i,n)
  if(u){next[i]^=1n<<BigInt(n);rows[i].push(u)}
 }))
 const d=rows.flat().length
 console.log('round',r,'removed',d)
 if(d===0)break
 cuts.push(rows)
 layers.push(next)
}
const name='A273568Prune'+prime
const head='namespace Sun273568.Prune'+prime+'\nset_option maxHeartbeats 180000000\nset_option maxRecDepth 56000\n'
const end='end Sun273568.Prune'+prime+'\n'
const output=(f,c)=>fs.writeFileSync(name+f+'.lean',c)
const last=layers.length-1
let keep=[],sum=0
layers[last].forEach((m,i)=>{
 let l=[]
 visit(m,n=>{
  let [[a,b],[c,d],[e,f]]=decode(n)
  let id=i*576*(prime+1)**2+(b+4*a)+16*(d+6*c)+576*(f+(prime+1)*e)
  l.push(tup([n,id*4+b]))
  sum++
 })
 keep.push('def keep'+i+' : List (ℕ × ℕ) := '+list(l)+'\ntheorem saved'+i+' : retainedMask '+tup(reps[i])+' keep'+i+' = live layer'+last+' '+tup(reps[i])+' := by decide +kernel')
})
console.log('remaining',sum)
check(sum===expected)
output('Layers','import '+name+'Defs\n'+head+layers.map((xs,r)=>'def layer'+r+' : Layer := '+list(xs.map((m,i)=>tup([reps[i],hex(m)])))).join('\n')+'\n'+keep.join('\n')+'\n'+end)
cuts.forEach((rows,r)=>rows.forEach((l,i)=>{
 const key='r'+r+'x'+i
 output(key,'import '+name+'Layers\n'+head+'def '+key+' : List Cut := '+list(l)+'\ntheorem ok'+key+' : validRow layer'+r+' layer'+(r+1)+' '+tup(reps[i])+' '+key+' = true := by decide +kernel\n'+end)
}))

