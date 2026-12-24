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
// Multi-prime signed-permutation check for odd n.
"use strict";
const fs=require('node:fs');
const put=a=>'('+a.join(',')+')'
const seq=x=>'['+x.map(put).join(',')+']'
const records=fs.readFileSync('odd-edges.ndjson','utf8').trim().split(/\r?\n/).map(s=>JSON.parse(s))
for(let [f,{primes,req,k,arcs}] of records.entries()){
 const p=primes[k],dirs=rotations(p).dirs, reps=labels(1,true).reps
 let size=1, stride,other=[]
 for(let j=0;j<primes.length;j++){
   let q=primes[j]
   if(k==j)stride=size
   else other.push([q,size,req[j],seq(rotations(q).dirs)])
   size*=(q+1)**req[j]
 }
 function dec(key){
   let id=Math.floor(key/(p+1)),a=key%(p+1),i=Math.floor(id/stride)%(p+1),j=Math.floor(id/stride/(p+1))%(p+1)
   check(a===i||a===j)
   return {x:reps[Math.floor(id/size)],go:dirs[a],back:dirs[a===i?j:i]}
 }
 for(let [src,dst,M] of arcs){
   let a=dec(src),b=dec(dst)
   check(same(mod(mul(M,a.x),11),mod(sc(b.x,p),11)))
   let r=mul(tr(M),b.back), u=r[a.go.indexOf(1)]
   check(u%p===0 && same(mod(r,p*p),mod(sc(a.go,u),p*p)))
 }
 const pack=([a,b,c])=>BigInt(a*1024+b*32+c)
 const keys=arcs.map(([i])=>{
    const {x,go,back}=dec(i)
    let h=pack(x)*32768n+pack(back), id=Math.floor(i/(p+1))
    for(let [q,st,ct] of other){
       let val=Math.floor(id/st)
       for(let t=0;t<ct;t++){
        h=h*1048576n+BigInt(q)*32768n+pack(rotations(q).dirs[val%(q+1)])
        val=Math.floor(val/(q+1))
       }
    }
    return [h,go]
 }).sort(([a],[b])=>a===b?0:a<b?-1:1)
 check(new Set(keys.map(e=>e[0])).size===arcs.length)
 function tree(arr){
    if(!arr.length)return '.nil'
    const k=arr.length>>1
    return '(.node '+arr[k][0]+' '+put(arr[k][1])+' '+tree(arr.slice(0,k))+' '+tree(arr.slice(k+1))+')'
 }
 let s='import A273568Projection\nimport A273568Mark'+f+'\nnamespace Sun273568.Mark\nopen Sun273568.Walk\n'
 s+='def table'+f+' : Index := '+tree(keys)+'\n'
 s+='set_option maxHeartbeats 30000000 in\nset_option maxRecDepth 16000 in\ntheorem both'+f+' : family'+f+'.all (both book'+f+' table'+f+') = true := by decide +kernel\nend Sun273568.Mark\n#print axioms Sun273568.Mark.both'+f+'\n'
 fs.writeFileSync('A273568Index'+f+'.lean',s)
}
console.log('checked all projection keys')
