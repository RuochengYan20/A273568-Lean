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
   checked++;
   maxDepth=Math.max(maxDepth,depth);maxBase=Math.max(maxBase,b);
   return;
 }
 if(++miss<=10)console.log("Miss",n)
}
let hist=Array(46).fill(0), tot=0, largest=0, classes=0;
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
 let last=Math.min(H,Math.floor((260*m**6-1)/22));
 if(first>last)continue;
 let size=1+Math.floor((last-first)/(2*M));
 for(let r=0;r<size;r++)verify(first+2*M*r);
 hist[m]+=size;tot+=size;classes++;largest=Math.max(largest,first+2*M*(size-1));
}
console.log({checked,miss,maxDepth,maxBase,M,classes,totalOdd:(H-B)/2,tot,largest,hist});

if(miss||checked!==tot)throw Error("Incomplete")
