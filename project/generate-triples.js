// Generates untrusted box certificates. Run beside A273568-rotations.js.
const fs=require('fs')
const src=fs.readFileSync('A273568-rotations.js','utf8')
const core=src.slice(0,src.indexOf('// p=5 supplies'))+src.slice(src.indexOf('function transport'),src.indexOf('function grid'))
const {rotations,labels,permutations,I,L,mul,mm,inv,mod,sc,transport,testBox,check}=new Function(core+';return {rotations,labels,permutations,I,L,mul,mm,inv,mod,sc,transport,testBox,check}')()
const tuple=v=>'('+v.map(t=>Array.isArray(t)?tuple(t):t).join(',')+')'
const head='namespace Sun273568.Triples\nopen Field\nset_option maxHeartbeats 80000000\nset_option maxRecDepth 30000\n'
const end='end Sun273568.Triples\n'
function subsets(n){
 let l=[]
 for(let i=n-1;i>=1;i--)for(let j=n;j>i;j--)l.push([i,j])
 return l
}
function stripe(w,n,d){
 const a=subsets(n), base=(1n<<BigInt(w))-1n
 return a.reduce((v,b,j)=>v|(!d||b.includes(d)?base<<BigInt(j*w):0n),0n)
}
function rep(m,w,n){
 let z=0n
 for(let i=0;i<n;i++)z|=m<<BigInt(i*w)
 return z
}
function generate(p){
 const U=rotations(3),V=rotations(5),W=rotations(p), H=15*p
 const {reps}=labels(1,true)
 const mats=[]
 const size=p*(p+1)/2, full=(1n<<BigInt(size*90))-1n
 const m3=Array.from({length:5},(_,d)=>stripe(size*15,4,d))
 const m5=Array.from({length:7},(_,d)=>rep(stripe(size,6,d),size*15,6))
 const mp=Array.from({length:p+2},(_,d)=>rep(stripe(1,p+1,d),size,90))
 for(let i=0;i<=4;i++){
  const A=i?U.R[i-1]:I, v=transport(A,V,5)
  for(let j=0;j<=6;j++){
   const B=j?mm(V.R[v[j-1]],A):A,w=transport(B,W,p)
   for(let k=0;k<=p+1;k++){
    const T=k?mm(W.R[w[k-1]],B):B
    const h=(i?3:1)*(j?5:1)*(k?p:1)
    const score=(i?1:2)*(j?1:3)*(k?1:(p+1)/2)
    mats.push({i,j,k,M:T.map(row=>sc(row,H/h)),mask:m3[i]&m5[j]&mp[k],score})
   }
  }
 }
 mats.sort((a,b)=>b.score-a.score)
 let names=[],entries=new Map()
 function id(T,t){
  const key=T.join()
  if(!entries.has(key)){
   const n='o'+p+'_'+entries.size
   names.push('def '+n+' : Panels.Entry := ⟨'+tuple(T)+','+t.i+','+t.j+','+t.k+'⟩')
   entries.set(key,n)
  }
  return entries.get(key)
 }
 const output=(f,c)=>fs.writeFileSync('A273568Triple'+f+'.lean',c)
 let allBad=0
 for(const [ix,x] of reps.entries()){
  const opt=mats.map(t=>({...t,choices:permutations.filter(P=>P[0][0]).map(P=>mm(P,t.M)).filter(T=>{
   const Z=mm(L,T)
   return (Z[0].reduce((s,a,i)=>s+a*x[i],H)%11===0)&&(Z[1].reduce((s,a,i)=>s+a*x[i],H)%11===0)
  }).map(T=>({T,R:mm(L,T)}))})).filter(t=>t.choices.length)
  let lines=[],nodes=0,used=0,bad=0n,keys=[]
  for(let axis=0;axis<3;axis++)for(let sign of [1,-1]){
   let b=sc(I[axis],sign),rad=I[axis].map(v=>1-v),i=(axis+1)%3,j=(axis+2)%3
   function make(y,g,left){
    nodes++
    let len=4**g+(Math.abs(y[i])+1)**2+(Math.abs(y[j])+1)**2
    let sel=[],need=left
    for(let t of opt){
     if(!(t.mask&need))continue
     const ch=t.choices.find(c=>testBox(c.R,y,I,i,j,H,8,len))
     if(!ch)continue
     need &=~t.mask
     sel.push([t,ch.T])
     if(!need)break
    }
    let take=left&~need, later=0n
    for(let n=sel.length-1;n>=0;n--){
     const m=sel[n][0].mask
     if(!(m&take&~later))sel.splice(n,1)
     else later|=m
    }
    used+=sel.length
    const l='['+sel.map(([t,T])=>id(T,t)).join(',')+']'
    if(g===4||need===0n)return ['(.leaf '+l+')',need]
    const subs=[[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]].map(u=>make(y.map((v,k)=>2*v+u[k]*rad[k]),g+1,need))
    return ['(.split '+l+' '+subs.map(v=>v[0]).join('\n ')+')',subs.reduce((v,p)=>v|p[1],0n)]
   }
   let [tree,miss]=make(b,0,full)
   const key='q'+p+'x'+ix+'f'+lines.length
   keys.push(key)
   bad|=miss
   lines.push('def '+key+' : Tree := '+tree+'\ntheorem ok'+key+' : (covered '+p+' dirs'+p+' '+[x,b,rad].map(tuple).join(' ')+' '+key+' ||| 0x'+miss.toString(16)+') = 0x'+full.toString(16)+' := by decide +kernel')
  }
  const nb=bad.toString(2).split('1').length-1
  console.log(p,ix,nodes,used,entries.size,nb)
  allBad+=nb
  output('q'+p+'x'+ix,'import A273568TripleMoves'+p+'\n'+head+lines.join('\n')+'\n'+end)
 }
 output('Moves'+p,'import A273568TripleDefs\nimport A273568Field'+p+'\n'+head+names.join('\n')+'\n'+end)
 console.log('total residual',p,allBad)
}
for(const p of process.argv.slice(2))generate(Number(p))

