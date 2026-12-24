// Emits untrusted hints. Only the Lean kernel establishes coverage.
const fs=require('fs'),assert=require('assert')
const S={7:[13,9],47:[13,8],53:[10,9],61:[11,8],73:[11,10],79:[15,9],83:[15,13],137:[48,16],149:[24,12],181:[32,16],241:[48,12]}
const seeds={}
const mod=(x,p)=>(x%p+p)%p
const low=w=>(1n<<BigInt(w))-1n
for(const p of Object.keys(S).map(Number)){
 let mask=0n,inv=0
 for(let i=0;i<p;i++){
  if(22*3840*i%p==1)inv=i
  for(let j=1;j<p;j++)if((22*3840*i+j*j)%p==0)mask|=1n<<BigInt(i)
 }
 assert(inv)
 seeds[p]={inv,mask:mask|(mask<<BigInt(p))}
}
const W=Array.from({length:3840},()=>[])
for(const line of fs.readFileSync("A273568-witnesses.txt","utf8").trim().split(/\r?\n/)){
 const [n,w,x,y,z,m]=line.split(" ").map(BigInt)
 const key=(n<<89n)+((w+1048576n)<<68n)+(x<<48n)+(y<<28n)+(z<<8n)+m
 W[Number(n%3840n)].push([Number(n),key])
}
const stats={bands:0,rows:0,ws:0,span:0}
function plan(a){
 const M=[]
 for(let m=1;m<=130;m++){
  if(m%3==0||m%11==0)continue
  const t=4*m**6
  let r=mod(22*a-t,512)
  if(r%256==0)continue
  while(r%4==0)r/=4
  if(r%8==7)continue
  const h=mod(t-22*a,5)
  if([0,1,4].includes(h))M.push([m,t,h?1:0])
 }
 const cutoff=({32:2272000000,3104:2272000000,416:416000000,3488:416000000,3744:96000000})[a]||36000000
 let v=a+3840*Math.ceil((cutoff-a)/3840),bs=[]
 const ws=W[a].filter(([n])=>n>=v)
 const first=v
 let out='',stack=[],at=v,size=0
 function flush(){
  if(!bs.length)return
  let k=at
  out+='def block'+k+' : List Band := ['+bs.join(',\n')+']\ntheorem piece'+k+' : chunk '+v+' '+k+' block'+k+' = true := by decide +kernel\n'
  stack.push(k)
  bs=[];size=0;at=v
 }
 const primes=Object.keys(S).map(Number)
 const data=primes.map(p=>M.map(([m,t,k])=>[m,Number((BigInt(t)*(1n+BigInt(S[p][k])**2n)+21n)/22n),mod(t,p)]))
 while(true){
  let next=Infinity
  const rows=primes.map((p,i)=>{
   let bits=0n,ds=[]
   for(const [m,bound,t] of data[i]){
    if(bound>v){next=Math.min(next,bound);continue}
    const b=mod((22*(v%p)-t)*seeds[p].inv,p)
    const h=(seeds[p].mask>>BigInt(b))&low(p)
    if((bits|h)!=bits){ds.push(b*256+m);bits|=h}
   }
   const count=bits.toString(2).replace(/0/g,'').length
   return {p,bits,ratio:count/p,str:'('+p+',['+ds.join(',')+'])'}
  }).sort((x,y)=>y.ratio-x.ratio)
  if(rows[0].ratio==1){
   flush()
   out+='theorem last'+a+' : scan '+rows[0].str+' '+v+' [] = true := by decide +kernel\n'
   out+='theorem chain'+a+' : Chain (start '+a+') := by\n  change Chain '+first+'\n'
   out+=stack.map(k=>'  refine Chain.more piece'+k+' ?_\n').join('')
   return out+'  exact Chain.last last'+a+'\n'
  }
  assert(Number.isFinite(next))
  let w=Math.min(2097152,Math.max(1024,Math.ceil((next-v)/3840)))
  const rest=ws.filter(([n])=>n>=v)
  if(rest.length>96)w=Math.min(w,(rest[96][0]-v)/3840)
  let hit=0n,rs=[],ks=[]
  for(const [n,k] of ws)if(n>=v&&n<v+3840*w){hit|=1n<<BigInt((n-v)/3840);ks.push([n,k])}
  const full=low(w)
  for(let {p,bits,str} of rows){
   if(hit==full||!bits)break
   for(let j=p;j<w;j*=2)bits|=bits<<BigInt(j)
   const h=(hit|bits)&full
   if(h!=hit){rs.push(str);hit=h}
  }
  if(hit!=full){
   const miss=hit^full
   w=(miss&-miss).toString(2).length-1
   assert(w>0,'gap at '+v)
  }
  ks=ks.filter(([n])=>n<v+3840*w)
  bs.push('('+w+',['+rs.join(',')+'],['+ks.map(x=>x[1]).join(',')+'])')
  stats.ws+=ks.length; stats.span+=w;stats.bands++;stats.rows+=rs.length
  v+=3840*w
  size+=bs.at(-1).length
  if(v-at>=3840*16777216||size>6000)flush()
 }
}
let header='import A273568Strips\nnamespace Sun273568.Strips\nset_option maxRecDepth 16000\nset_option maxHeartbeats 10000000\n'

header=header.replace('A273568Strips','A273568Chunks')
;[928,1312,1696,2464,3616,544].forEach((a,i)=>{
 const out=plan(a)
 fs.writeFileSync('A273568StripData'+(18+i)+'.lean',header+out+'end Sun273568.Strips\n')
 console.log(a,out.length,stats)
})

