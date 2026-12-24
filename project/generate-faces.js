"use strict";
// Run with node A273568-rotations.js. No libraries or floating point tests.
// Arrays of three integers are column vectors except for the rows of a matrix.
const check = (ok, msg) => { if (!ok) throw Error(msg || "certificate failed"); };
const dot = (x,y) => x[0]*y[0]+x[1]*y[1]+x[2]*y[2];
const sc = (x,a) => x.map(b=>a*b);
const mul = (A,x) => A.map(r=>dot(r,x));
const I = [[1,0,0],[0,1,0],[0,0,1]];
const tr = A => [0,1,2].map(i=>A.map(r=>r[i]));
const mm = (A,B) => A.map(row=>tr(B).map(col=>dot(row,col)));
const mod = (x,p) => x.map(v=>(v%p+p)%p);
const same = (x,y) => x.join()==y.join();
function inv(x,p) {
    for(let i=1;i<p;i++) if ((x*i-1)%p==0) return i;
    throw Error("nonunit");
}
function key(v,p){
    return mod(sc(v,inv(v.find(x=>x%p),p)),p).join();
}
const matrix = [[1,1,2,-4],[-1,1,4,2],[-2,-4,1,-1],[4,-2,1,1]];
for(let i=0;i<4;i++)for(let j=0;j<4;j++)
    check(matrix[i].reduce((s,a,k)=>s+a*matrix[j][k],0)==(i==j?22:0));
// L = the last three columns of the transpose.
const u=matrix[0], L=u.map((_,i)=>matrix.slice(1).map(a=>a[i]));
const permutations=[];
for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(i!=j)
    for(let a of [-1,1])for(let b of [-1,1])for(let c of [-1,1])
        permutations.push([sc(I[i],a),sc(I[j],b),sc(I[3-i-j],c)]);
// Enumerate all mod-11 vectors of norm -t^2, up to signed permutations.
// For odd n, coordinate zero is the unique even coordinate.
function labels(t,odd) {
    const group=permutations.filter(P=>!odd||P[0][0]!=0);
    const seen=new Set(), reps=[], memo=new Map();
    for(let a=0;a<11;a++)for(let b=0;b<11;b++)for(let c=0;c<11;c++){
        const x=[a,b,c];
        if ((dot(x,x)+t*t)%11 || seen.has(x.join())) continue;
        reps.push(x);
        for(const P of group)seen.add(mod(mul(P,x),11).join());
    }
    check(seen.size==(t?132:121));
    const all=group.map(P=>mm(L,P));
    function lifts(x){
        let id=x.join();
        if(!memo.has(id)) memo.set(id,all.filter(A=>A.every((a,i)=>(dot(a,x)+t*u[i])%11==0)));
        return memo.get(id);
    }
    return {reps,lifts};
}
// Quaternion rotations. Verify the exact properties used in the proof.
const cache=new Map();
function rotations(p){
    check(p>=3 && p<=1000); for(let k=2;k*k<=p;k++)check(p%k!=0);
    let root=0;while((root+1)**2<=p)root++;
    if(cache.has(p))return cache.get(p);
    const R=[],keys=[];
    for(let a=0;a*a<=p;a++)for(let b=-root;b*b<=p;b++)if(a*a+b*b<=p)
    for(let c=-root;c*c<=p;c++)if(a*a+b*b+c*c<=p)
    for(let d=-root;d*d<=p;d++){
        if(a*a+b*b+c*c+d*d!=p)continue;
        let A=[[p-2*(c*c+d*d),2*(b*c-a*d),2*(b*d+a*c)],
               [2*(b*c+a*d),p-2*(b*b+d*d),2*(c*d-a*b)],
               [2*(b*d-a*c),2*(c*d+a*b),p-2*(b*b+c*c)]];
        if(!A.every((r,i)=>same(mod(r,2),I[i])))continue;
        const rows=A.filter(r=>r.some(x=>x%p));
        if(!rows.length)continue;
        const k=key(rows[0],p);
        if(keys.includes(k))continue;
        check(rows.every(r=>key(r,p)==k));
        check(same(mm(tr(A),A),I.map(r=>sc(r,p*p))));
        keys.push(k);R.push(A);
    }
    check(keys.length==p+1);
    const dirs=keys.map(s=>s.split(",").map(Number));
    check(dirs.every(v=>dot(v,v)%p==0));
    // For the finite field test only p=3,5,17 are needed.
    if([3,5,17].includes(p)){
        let values=new Set();
        for(let i=0;i<p;i++)values.add(i*i%p);
        for(let a=0;a<p;a++)for(let b=0;b<p;b++)for(let c=0;c<p;c++){
            const v=[a,b,c],minus=(p-dot(v,v)%p)%p;
            if(values.has(minus))
                check(dirs.filter(d=>dot(d,v)%p==0).length >= (minus?2:1));
        }
    }
    let result={R,keys,dirs};cache.set(p,result);return result;
}
// A face of max |X_i|=1 is covered by closed squares. A square has centre
// x/2^g, and free coordinates i,j have half-width 1/2^g.
// The columns of E describe the images of the original basis vectors.
function testBox(A,y,E,i,j,H,C,len){
    function low(a){return dot(a,y)-Math.abs(dot(a,E[i]))-Math.abs(dot(a,E[j]));}
    let [w,x,b,z]=A;
    const a=low(z);
    if(a<0||low(b)<0||Math.max(low(w),low(x))<0)return false;
    const left=C*C*a*a, right=16*H*H*len;
    check(Number.isSafeInteger(left)&&Number.isSafeInteger(right));
    return left>=right;
}
function faces(reps,accept){
    let boxes=0,deep=0;
    function box(label,x,i,j,g){
        boxes++;deep=Math.max(g,deep);
        const len=4**g+(Math.abs(x[i])+1)**2+(Math.abs(x[j])+1)**2;
        if(accept(label,x,i,j,len))return;
        check(g<9,"uncovered "+[label,x]);
        for(let a of [-1,1])for(let b of [-1,1]){
            let y=sc(x,2);y[i]+=a;y[j]+=b;
            box(label,y,i,j,g+1);
        }
    }
    for(let r of reps)for(let k=0;k<3;k++)for(let a of [-1,1])
        box(r,sc(I[k],a),(k+1)%3,(k+2)%3,0);
    return [boxes,deep];
}
// Direct check of denominator 45 for even inputs where n mod 3 differs from 1.
// Test integrality independently on every mod-9 and mod-5 vector.
function residueMask(p,fn) {
  let mask=0n;
  for (let i=0;i<p**3;i++){
    let v=[i%p,Math.floor(i/p)%p,Math.floor(i/(p*p))];
    if(fn(v)) mask |= 1n<<BigInt(i*(p==9?1:729));
  }
  return mask;
}
const wanted=residueMask(9,v=>dot(v,v)%3==2)*residueMask(5,v=>[0,1,4].includes(dot(v,v)%5));
const Q=rotations(3).R, R=rotations(5).R;
const moves=[I.map(r=>sc(r,9))];
for(let A of Q){
  moves.push(A.map(r=>sc(r,3)));
  for(let B of Q)if(!same(B,tr(A)))moves.push(mm(B,A));
}
const masks=[];
for(let A of moves)for(let B of [I.map(r=>sc(r,5)),...R]){
  let M=mm(B,A);
  check(same(mm(tr(M),M),I.map(r=>sc(r,45*45))));
  let mask=p=>residueMask(p,v=>mul(M,v).every(t=>t%p==0));
  masks.push({M,bits:mask(9)*mask(5)});
}
check(masks.length===119);
const {reps}=labels(1,false);
const fs=require('fs');
const dir='';
const triple=r=>'('+r.map(a=>Array.isArray(a)?triple(a):a).join(',')+')';
const code=new Map();
function vec(M,p){
 for(let d of M){
  for(let q=1;q<=p;q++){
   const t=mod(sc(d,q),p);
   const s=M.map(row=>Array.from({length:p},(_,i)=>i).find(k=>same(mod(sc(t,k),p),mod(row,p))));
   if(s.includes(undefined))continue;
   if(t.some(z=>z%3)&&p==9&&t.find(z=>z%3)!=1)continue;
   if(p==5&&t.some(Boolean)&&t.find(Boolean)!=1)continue;
   return [t,s];
  }
 }
 throw Error('row');
}
function move(M){
 const id=M.join();
 if(!code.has(id)){
  const name='a'+code.size;
  code.set(id,[name,'def '+name+' : Move := ⟨'+[M,...vec(M,9),...vec(M,5)].map(triple).join(',')+'⟩']);
 }
 return code.get(id)[0];
}
let statements=[];
const head='namespace Sun273568.Geo\nset_option maxHeartbeats 15000000\nset_option maxRecDepth 6000\n';
for(let r of reps){
 let opts=masks.map(({M,bits})=>({bits,good:permutations.map(P=>mm(P,M)).filter(T=>mm(L,T).every((row,i)=>(dot(row,r)+45*u[i])%11==0))}));
 for(let axis=0;axis<3;axis++)for(let a of [1,-1]){
  let b=sc(I[axis],a),rad=I[axis].map(x=>1-x),i=(axis+1)%3,j=(axis+2)%3;
  function tree(x,g){
   let need=wanted,sel=[],len=4**g+(Math.abs(x[i])+1)**2+(Math.abs(x[j])+1)**2;
   for(let {bits,good} of opts){
    if(!(need&bits))continue;
    let M=good.find(T=>testBox(mm(L,T),x,I,i,j,45,8,len));
    if(!M)continue;
    sel.push(move(M));need &= ~bits;
    if(!need)return '(.leaf ['+sel.join(',')+'])';
   }
   check(g<6);
   return '(.branch '+[[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]].map(s=>tree(x.map((w,k)=>2*w+s[k]*rad[k]),g+1)).join('\n ')+')';
  }
  let k=statements.length;
  statements.push('def t'+k+' : Tree := '+tree(b,0)+'\ntheorem check'+k+' : ok '+[r,b,rad].map(triple).join(' ')+' t'+k+' = true := by decide +kernel\n');
 }
}
console.log(code.size,statements.map(x=>x.length));
fs.writeFileSync(dir+'A273568Moves.lean','import A273568GeoDefs\n'+head+[...code.values()].map(x=>x[1]).join('\n')+'\nend Sun273568.Geo\n');
for(let k=0;k<5;k++)fs.writeFileSync(dir+'A273568Faces'+k+'.lean','import A273568Moves\n'+head+statements.slice(k*6,k*6+6).join('\n')+'end Sun273568.Geo\n');
