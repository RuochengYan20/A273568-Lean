'use strict'
// Fast independent scan of the four-prime certificate data. No Lean assumptions are added.
// Run beside the six Walk modules. Node built-ins only.
const fs=require('node:fs'),assert=require('node:assert/strict')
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
    // Check the lower bound on the number of lines for every residue.
    {
        let values=new Set();
        for(let i=0;i<p;i++)values.add(i*i%p);
        for(let a=0;a<p;a++)for(let b=0;b<p;b++)for(let c=0;c<p;c++){
            const v=[a,b,c],minus=(p-dot(v,v)%p)%p;
            if(values.has(minus)){
                const count=dirs.filter(d=>dot(d,v)%p==0).length;
                check(minus ? count===2 : count>=1);
            }
        }
    }
    let result={R,keys,dirs};cache.set(p,result);return result;
}

const {reps}=labels(1,true)
const signed=permutations.filter(A=>A[0][0])
const orientations=new Map()
function orient(x){
 const k=x.join()
 if(!orientations.has(k)) orientations.set(k,signed.filter(P=>{
  const r=mul(P,x)
  return (dot(L[0],r)+1)%11===0 && (dot(L[1],r)+1)%11===0 &&
    (dot(L[2],r)+2)%11===0 && (dot(L[3],r)-4)%11===0
 }))
 return orientations.get(k)
}
const cases=[[1,17,19],[2,17,23],[3,17,29],[5,19,23],[6,19,29],[8,23,29]]
const time=()=>performance.now()/1000
const secs=t=>+(time()-t).toFixed(3)
const tup=a=>'('+a.map(v=>Array.isArray(v)?tup(v):v).join(',')+')'
const lsb=m=>31-Math.clz32(m&-m)
function run([fam,p,q],output){
 const t0=time(),P=p+1,Q=q+1,pr=[3,5,p,q],H=15*p*q,A=pr.map(rotations)
 const full=(1<<Q)-1
 const idx=A.map(G=>new Map(G.keys.map((s,i)=>[s,i])))
 const mats=[]
 // Each cell describes a Cartesian product of four direction sets.
 // A zero in the cell specifies a wildcard.
 function grow(j,M,h,ds,mass){
  if(j<4){
   grow(j+1,M,h,ds.concat(0),mass*(pr[j]+1))
   for(let a=0;a<=pr[j];a++){
    const b=idx[j].get(key(mul(M,A[j].dirs[a]),pr[j]))
    check(b!==undefined)
    grow(j+1,mm(A[j].R[b],M),h*pr[j],ds.concat(a+1),mass)
   }
   return
  }
  const [i,l,k,e]=ds
  const rows=[]
  for(let j=0;j<6;j++) if(!l||l===j+1)
   for(let a=0;a<4;a++) if(!i||i===a+1)
    for(let b=0;b<P;b++)if(!k||k===b+1)rows.push((j*4+a)*P+b)
  const T=M.map(r=>sc(r,H/h))
  assert.deepEqual(mm(tr(T),T).map(r=>r.map(x=>x+0)),I.map(r=>sc(r,H*H)))
  assert.deepEqual(mod(mul(T,[0,1,1]),2),[0,1,1])
  for(let z=0;z<4;z++){
   const f=pr[z],d=ds[z]?A[z].dirs[ds[z]-1]:[0,0,0],a=d.indexOf(1)
   for(let r of T)for(let t=0;t<3;t++)
    check((r[t]-(a<0?0:r[a]*d[t]))%f===0,'direction')
  }
  mats.push({T,ds,mass,rows,mask:e?1<<(e-1):full})
 }
 grow(0,I,1,[],1)
 mats.sort((a,b)=>b.mass-a.mass)
 const setup=secs(t0)
 let nodes=0,leaves=0,used=0,options=0
 const S=new Set(),scale=inv(H%11,11),stride=24*P*P*Q*Q
 const offsets=Array.from({length:24},(_,i)=>P*i)
 const trace=[]
 for(let [ix,x] of reps.entries()){
  const opt=[]
  for(const a of mats){
   const r=mod(sc(mul(a.T,x),scale),11)
   for(let B of orient(r)){
    const T=mm(B,a.T),R=mm(L,T)
    opt.push({T,R,ds:a.ds,rows:a.rows,mask:a.mask})
   }
  }
  options+=opt.length
  // Flat coefficient arrays keep the inner loop free of matrix and vector allocation.
  const strideC=16,coeff=new Int32Array(strideC*opt.length)
  for(let axis=0;axis<3;axis++)for(let sign of [1,-1]){
   const i=(axis+1)%3,j=(axis+2)%3
   if(sign===1)for(let t=0;t<opt.length;t++){
    const R=opt[t].R
    for(let h=0;h<4;h++){
     const k=t*strideC+4*h,v=R[h]
     check(v.every(x=>Number.isInteger(x)&&Math.abs(x)<=7*H),'invalid coefficient')
     for(let u=0;u<3;u++)coeff[k+u]=v[u]
     coeff[k+3]=Math.abs(v[i])+Math.abs(v[j])
    }
   }
   function step(y,g,prev){
    const r=prev.slice(),sel=[]
    nodes++
    const rhs=16*H*H*(4**g+(Math.abs(y[i])+1)**2+(Math.abs(y[j])+1)**2)
    check(Number.isSafeInteger(rhs))
    let threshold=Math.floor(Math.sqrt(rhs/64))
    while(64*threshold**2<rhs)threshold++
    while(threshold>0&&64*(threshold-1)**2>=rhs)threshold--
    check(Number.isSafeInteger(64*threshold**2)&&64*threshold**2>=rhs&&64*(threshold-1)**2<rhs)
    const X=y[0],Y=y[1],Z=y[2],c=coeff
    for(let n=0;n<c.length;n+=16){
     if(c[n+12]*X+c[n+13]*Y+c[n+14]*Z-c[n+15]<threshold)continue
     if(c[n+8]*X+c[n+9]*Y+c[n+10]*Z<c[n+11])continue
     if(c[n]*X+c[n+1]*Y+c[n+2]*Z<c[n+3]&&c[n+4]*X+c[n+5]*Y+c[n+6]*Z<c[n+7])continue
     const a=opt[n>>>4],rows=a.rows,mask=a.mask
     let useful=false
     for(let t=0;t<rows.length;t++){
      const b=rows[t]
      if(r[b]&mask){r[b]&=~mask;useful=true}
     }
     if(useful)sel.push(a)
    }
    used+=sel.length
    // A survivor requires a 2 by 2 rectangle of missed directions.
    // A machine word represents all possible columns of an entire row.
    let split=false
    outer:for(let off of offsets)for(let a=1;a<P;a++){
     const u=r[off+a]
     if(!(u&(u-1)))continue
     for(let b=0;b<a;b++){
      let both=u&r[off+b]
      if(!(both&(both-1)))continue
      if(g<3){split=true;break outer}
      const base=ix*stride+off/P+24*(a+P*b)
      for(;both;both&=both-1){
       const l=lsb(both)
       for(let t=both&(both-1);t;t&=t-1)S.add(base+24*P*P*(lsb(t)+Q*l))
      }
     }
    }
    if(!split)leaves++
    const children=split?[[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]].map(v=>step(y.map((u,k)=>2*u+(axis===k?0:v[k])),g+1,r)):[]
    if(output&&ix===0&&axis===0&&sign===1)return {y,g,sel,children,r}
   }
   const T=step(sc(I[axis],sign),0,new Uint32Array(24*P).fill(full))
   if(T)trace.push(T)
  }
 }
 const geom=secs(t0),initial=S.size
 const targets=new Map()
 for(const [i,v] of reps.entries())for(const B of signed)targets.set(mod(mul(tr(B),v),11).join(),[i,B])
 const moves=reps.map(x=>pr.map((f,k)=>A[k].R.map(U=>{
  const [j,B]=targets.get(mod(sc(mul(U,x),inv(f,11)),11).join())
  const M=mm(B,U),b=idx[k].get(key(tr(M).find(r=>r.some(n=>n%f)),f))
  check(b!==undefined)
  const img=pr.map((s,l)=>l===k?null:A[l].dirs.map(d=>idx[l].get(key(mul(M,d),s))))
  for(let z=0;z<4;z++)if(z!==k)check(!img[z].includes(undefined)&&new Set(img[z]).size===A[z].dirs.length)
  return {j,M,b,img}
 })))
 const pair=(a,b,w)=>a>b?a+b*w:b+a*w
 const data=[]
 const map=new Map()
 const h=24*P*P
 for(let id of S){
  const a=id%4,b=(id/4|0)%6,c=(id/24|0)%P,d=(id/(24*P)|0)%P,e=(id/h|0)%Q,f=(id/(h*Q)|0)%Q
  const x=id/stride|0
  check(c>d&&e>f)
  const dst=[]
  for(let k=0;k<4;k++)for(let l of k===0?[a]:k===1?[b]:k===2?[c,d]:[e,f]){
   const {j,b:g,img}=moves[x][k][l]
   dst.push(j*stride+(k===0?g:img[0][a])+4*(k===1?g:img[1][b])+
     24*(k===2?g:pair(img[2][c],img[2][d],P))+h*(k===3?g:pair(img[3][e],img[3][f],Q)))
  }
  const rec={id,c,d,x,dst,k1:id-24*P*d,k2:id-24*(c+P*d-d),l1:id-h*Q*f,l2:id-h*(e+Q*f-f)}
  data.push(rec);map.set(id,rec)
 }
 let live=data,rounds=[]
 function projections(){
  const u=new Map(),v=new Map()
  for(let s of live){
   for(let i of [s.k1,s.k2])u.set(i,u.has(i)?-1:s.id)
   for(let i of [s.l1,s.l2])v.set(i,v.has(i)?-1:s.id)
  }
  return [u,v]
 }
 for(;;){
  const [u,v]=projections()
  const next=live.filter(({dst:d})=>S.has(d[0])&&S.has(d[1])&&u.has(d[2])&&u.has(d[3])&&v.has(d[4])&&v.has(d[5]))
  if(next.length===live.length)break
  rounds.push(live.length-next.length)
  live=next;S.clear()
  for(let s of live)S.add(s.id)
 }
 const [u]=projections()
 const expected=fs.readFileSync('A273568Walk'+fam+'.lean','utf8')
 const matrices=new Map([...expected.matchAll(/def (m\d+x\d+) : Mat := (.+)/g)].map(m=>[m[1],m[2].trim()]))
 const arcs=new Map()
 for(let m of expected.matchAll(/⟨(\d+),(\d+),(m\d+x\d+)⟩/g)){
  const a=+m[1],b=+m[2],M=matrices.get(m[3])
  check(!arcs.has(a)&&M!==undefined)
  arcs.set(a,[b,M])
 }
 assert.equal(arcs.size,2*live.length)
 for(let s of live)for(let [l,t] of [[s.c,2],[s.d,3]]){
  const step=moves[s.x][2][l],next=map.get(u.get(s.dst[t]))
  check(next&&(next.c===step.b||next.d===step.b))
  const a=s.id*P+l,b=next.id*P+(next.c===step.b?next.d:next.c)
  assert.deepEqual(arcs.get(a),[b,tup(step.M)])
 }
 const result={fam,p,q,states:12*24*(P*p/2)*(Q*q/2),nodes,leaves,used,options,initial,rounds,kept:live.length,arcs:arcs.size,setup,geom,seconds:secs(t0)}
 console.log(JSON.stringify(result))
 if(output)fs.writeFileSync('quad-sample-'+fam+'.json',JSON.stringify(trace))
}
const t=time()
if(process.argv[2]&&process.argv[2]!=='all'&&!cases.some(e=>e[0]===Number(process.argv[2])))throw Error('Use all, 1, 2, 3, 5, 6 or 8')
for(let e of cases)if(!process.argv[2]||process.argv[2]==='all'||Number(process.argv[2])===e[0])run(e,process.argv.includes('--sample')&&e[0]===8)
console.log('All requested stored arcs matched. Seconds '+secs(t))

