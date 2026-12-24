// Generates untrusted box certificates. Run beside A273568-rotations.js.
const fs=require('fs')
const src=fs.readFileSync('A273568-rotations.js','utf8')
const core=src.slice(0,src.indexOf('// p=5 supplies'))+src.slice(src.indexOf('function transport'),src.indexOf('function grid'))
const {rotations,labels,permutations,I,L,mul,mm,inv,mod,sc,transport,testBox,check}=new Function(core+';return {rotations,labels,permutations,I,L,mul,mm,inv,mod,sc,transport,testBox,check}')()
const tuple=v=>'('+v.map(t=>Array.isArray(t)?tuple(t):t).join(',')+')'
const cost={7:[13,9],47:[13,8],53:[10,9],61:[11,8],73:[11,10],79:[15,9],83:[15,13],137:[48,16],149:[24,12],181:[32,16],241:[48,12]}
const triple=(p,s,x)=>'g'+p+'x'+s+'x'+x
const head='namespace Sun273568.Panels\nset_option maxHeartbeats 40000000\nset_option maxRecDepth 16000\n'
const end='end Sun273568.Panels\n'
function generate(p){
 const U=rotations(3),V=rotations(5),W=rotations(p), H=15*p
 const {reps}=labels(1,false)
 const mats=[]
 const full=(1n<<BigInt(p+1))-1n
 for(let i=0;i<=4;i++){
  const A=i?U.R[i-1]:I, v=transport(A,V,5)
  for(let j=0;j<=6;j++){
   const B=j?mm(V.R[v[j-1]],A):A,w=transport(B,W,p)
   for(let k=0;k<=p+1;k++){
    const T=k?mm(W.R[w[k-1]],B):B
    const h=(i?3:1)*(j?5:1)*(k?p:1)
    const rows=[]
    for(let a=1;a<=4;a++)for(let b=1;b<=6;b++)if((!i||i==a)&&(!j||j==b))rows.push((a-1)*6+b-1)
    mats.push({i,j,k,M:T.map(row=>sc(row,H/h)),rows,keep:k?full^(1n<<BigInt(k-1)):0n,score:rows.length*(k?1:p+1)})
   }
  }
 }
 mats.sort((a,b)=>b.score-a.score)
 let names=[],entries=new Map()
 function id(T,t){
  const key=T.join()
  if(!entries.has(key)){
   const n='e'+p+'_'+entries.size
   names.push('def '+n+' : Entry := ⟨'+tuple(T)+','+t.i+','+t.j+','+t.k+'⟩')
   entries.set(key,n)
  }
  return entries.get(key)
 }
 const groups=[[],[]]
 for(const [ix,x] of reps.entries()){
  const opt=mats.map(t=>({...t,choices:permutations.map(P=>mm(P,t.M)).filter(T=>{
   const Z=mm(L,T)
   return (Z[0].reduce((s,a,i)=>s+a*x[i],H)%11===0)&&(Z[1].reduce((s,a,i)=>s+a*x[i],H)%11===0)
  }).map(T=>({T,R:mm(L,T)}))}))
  for(let s=0;s<2;s++){
   const C=cost[p][s],name=triple(p,s,ix)
   let lines=[],nodes=0,used=0,max=0
   const multi=m=>(m&(m-1n))!=0n
   function mark(B){
    const need=Array(24).fill(0n)
    for(let i=0;i<24;i++)if(multi(B[i])){
     if(!s){need[i]=B[i];continue}
     for(let j=i+1;j<Math.floor(i/6)*6+6;j++){
      const q=B[i]&B[j]
      if(multi(q)){need[i]|=q;need[j]|=q}
     }
    }
    return need
   }
   for(let axis=0;axis<3;axis++)for(let sign of [1,-1]){
    let b=sc(I[axis],sign),rad=I[axis].map(v=>1-v),i=(axis+1)%3,j=(axis+2)%3
    function make(y,g){
     nodes++
     let len=4**g+(Math.abs(y[i])+1)**2+(Math.abs(y[j])+1)**2
     let B=Array(24).fill(full),needs=B.slice(),sel=[]
     for(let t of opt){
      if(!t.rows.some(z=>needs[z]&~t.keep))continue
      const ch=t.choices.find(c=>testBox(c.R,y,I,i,j,H,C,len))
      if(!ch)continue
      for(let z of t.rows)B[z]&=t.keep
      sel.push([t,ch.T])
      needs=mark(B)
      if(!needs.some(Boolean)){
       used+=sel.length;max=Math.max(max,sel.length)
       return '(.leaf ['+sel.map(([t,T])=>id(T,t)).join(',')+'])'
      }
     }
     check(g<9,'uncovered '+[p,s,x,y])
     return '(.split '+[[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]].map(u=>make(y.map((v,k)=>2*v+u[k]*rad[k]),g+1)).join('\n ')+')'
    }
    const key=name+'f'+lines.length
    lines.push('def '+key+' : Tree := '+make(b,0)+'\ntheorem ok'+key+' : certify '+p+' ds'+p+' '+C+' '+Boolean(s)+' '+[x,b,rad].map(tuple).join(' ')+' '+key+' = true := by decide +kernel')
   }
   console.log(name,{nodes,used,max,entries:entries.size})
   groups[s].push(lines.join('\n'))
  }
 }
 const output=(f,c)=>fs.writeFileSync('A273568Panel'+f+'.lean',c)
 output('Moves'+p,'import A273568Panels\n'+head+'def ds'+p+' : List Vec := ['+W.dirs.map(tuple).join(',')+']\n'+names.join('\n')+'\n'+end)
 for(let s=0;s<2;s++)for(let j=0;j<5;j++)output(triple(p,s,j),'import A273568PanelMoves'+p+'\n'+head+groups[s][j]+'\n'+end)
}
for(const t of process.argv.slice(2))generate(Number(t))
