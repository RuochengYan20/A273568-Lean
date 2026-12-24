"use strict";
// Counts odd inputs whose first admissible m gives 260 m^6 > 22 n.
// This file is a separate calculation, not a Lean theorem.
const p=[3,5,17,19,23,29], M=p.reduce((a,b)=>a*b,1);
const B=100000000, H=100000000000;
const roots=p.map(q=>Array.from({length:q},(_,a)=>Array.from({length:46},(_,m)=>{
 let v=(4*m**6-22*a)%q;
 if(v<0)v+=q;
 if(!v)return 1;
 for(let i=1;i<q;i++)if(i*i%q===v)return 2;
 return 0;
})));
// Store one valid nonnegative base decomposition per odd base value.
// Each code uses 13 bits each for y and z, and m+1 in the top six bits.
const limit=8000000, data=new Uint32Array(limit/2);
for(let m=0;m<9;m++){
 const t=m**3;
 for(let z=0;11*z*z<=3*limit;z++){
  const u=t+2*z;
  for(let y=1-(z%2);y<=u;y+=2){
    const b=2*(u-y)**2+y*y+z*z;
    if(b<limit) data[b>>>1]=((m+1)<<26)|(y<<13)|z;
  }
 }
}
let checked=0, maxDepth=0, maxBase=0, miss=0;
function verify(n){
 let d=Math.floor(Math.sqrt(n/2)), depth=0;
 for(;d>=0;d--,depth++){
   const b=n-2*d*d;
   if(b>=limit)break;
   const code=data[b>>>1]; if(!code)continue;
   const m=(code>>>26)-1, y=(code>>>13)&8191, z=code&8191;
   const s=m**3-y+2*z, w=s-d, x=s+d;
   if(!Number.isSafeInteger(n)||w*w+x*x+y*y+z*z!==n||x<0||y<0||z<0||m<0||w+x+2*y-4*z!==2*m**3)throw Error("bad witness "+n);
   return [m,y,z,s,d];
   maxDepth=Math.max(maxDepth,depth);maxBase=Math.max(maxBase,b);
   return;
 }
 if(++miss<=10)console.log("Miss",n)
}

const fs=require('fs');
const bins=Array.from({length:46},()=>[])
for(let i=0;i<M;i++){
 let [a,b,c,d,e,f]=p.map((q,j)=>roots[j][i%q]);
 let m=1;for(;m<=45;m++){
   if(m%11===0||!a[m]||!b[m])continue;
   let score=(c[m]===2)+(d[m]===2)+(e[m]===2)+(f[m]===2);
   if(score>=2 || score>=1&&a[m]===2&&b[m]===2)break;
 }
 if(m===46)throw Error("Missing residue");
 let first=B+1+(i-(B+1)%M+M)%M;
 if(first%2===0)first+=M;

 if(m>=15)bins[m].push(first)
}
const thresh=m=>Math.ceil(260*m**6/22);
function heights(m){return Math.ceil((thresh(m)-B-1)/(2*M))}
const cap=+(process.argv[2]||100000)
const hexchars=2048
function plane(xs,j){
 const size=Math.ceil(xs.length/8)
 const buf=Buffer.alloc(size)
 for(let i=0;i<xs.length;i++)if((xs[i]>>>j)&1)buf[i>>>3]|=1<<(i&7)
 let hex=buf.reverse().toString('hex')
 let chunks=[]
 for(let i=hex.length;i>0;i-=hexchars)chunks.push('0x'+hex.slice(Math.max(i-hexchars,0),i))
 function bal(x){if(x.length===1)return x[0];let k=x.length>>1;return '('+bal(x.slice(0,k))+' ||| ('+bal(x.slice(k))+' <<< '+(4*hexchars*k)+'))'}
 return bal(chunks)
}
function planes(xs){let max=xs.reduce((a,b)=>Math.max(a,b),0);return '[\n'+Array.from({length:32-Math.clz32(max)},(_,j)=>plane(xs,j)).join(',\n')+']'}
function emit(first,h,id){
 let v=[[],[],[],[],[]]
 for(let j=0;j<h;j++)for(let a of first){
   let r=verify(a+2*M*j)
   if(!r)throw Error('no code '+a+' '+j)
   r.forEach((q,k)=>v[k].push(q))
 }
 return 'def b'+id+' : Block := ⟨'+first.length+', '+h+', '+[first,...v].map(planes).join(',\n')+'⟩\n\nset_option maxRecDepth 8000 in\nset_option maxHeartbeats 3000000 in\ntheorem test'+id+' : test b'+id+' = true := by decide +kernel\n\n'
}
const prefix='import A273568Vector\nnamespace Sun273568.Batch\n'
let n=0,c=0;
for(let m=15;m<=45;m++){
 const arr=bins[m],h=heights(m)
 if(!arr.length)continue;
 let w=Math.max(1,Math.floor(cap/h)),sz=Math.ceil(arr.length/w);
 console.log(m,arr.length,h,sz);
 n+=arr.length*h;c+=sz
 if(process.argv[3]==='full'){
   let s=prefix
   for(let u=0;u<sz;u++)s+=emit(arr.slice(u*w,(u+1)*w),h,m+'x'+u);
   const ids=Array.from({length:sz},(_,u)=>m+'x'+u);
   s+='\ndef group'+m+' : List Block := ['+ids.map(i=>'b'+i).join(',')+']\n'
   s+='theorem valid'+m+' : (group'+m+').all test = true := by\n  simp only [group'+m+',List.all_cons,List.all_nil,'+ids.map(i=>'test'+i).join(',')+',Bool.and_true]\n'
   fs.writeFileSync('A273568Block'+m+'.lean',s+'end Sun273568.Batch\n#print axioms Sun273568.Batch.valid'+m+'\n')
 }else if(m===15){
   const text=prefix+emit(arr.slice(0,w),h,'example')+'end Sun273568.Batch\n#print axioms Sun273568.Batch.testexample\n'
   fs.writeFileSync('A273568Bench.lean',text)
 }
}
console.log(n,c)
