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
// p=5 supplies at least one possible move. q supplies two. After a q
// move at least one q move remains, excluding the exact inverse.
function even(q,t,C,depth){
    const P=rotations(5), Q=rotations(q), {reps,lifts}=labels(t,false);
    const rev=Q.R.map(A=>Q.R.findIndex(B=>same(tr(A),B)));
    check(rev.every(x=>x>=0));
    const moved=Q.R.map(A=>P.dirs.map(d=>P.keys.indexOf(key(mul(A,d),5))));
    check(moved.every(row=>new Set(row).size==6&&row.every(j=>j>=0)));
    function next(A,v,p){return mod(sc(mul(A,v),inv(p,11)),11);}
    return faces(reps,(v,x,i,j,len)=>{
        function covered(r,y,E,H,k,back,D){
            if(lifts(r).some(A=>testBox(A,y,E,i,j,H,C,len)))return true;
            const B=P.R[k];
            if(lifts(next(B,r,5)).some(A=>testBox(mm(A,B),y,E,i,j,5*H,C,len)))return true;
            if(D==0)return false;
            let need=back<0?2:1;
            for(let a=0;a<Q.R.length;a++)if(a!=back){
                const A=Q.R[a];
                if(!covered(next(A,r,q),mul(A,y),E.map(v=>mul(A,v)),
                    H*q,moved[a][k],rev[a],D-1) && --need==0)return false;
            }
            return true;
        }
        return P.R.every((_,k)=>covered(v,x,I,1,k,-1,depth));
    });
}
for(let args of [[3,1,8,2],[17,0,18,1]])
    console.log("even q,t,C,depth",args,"boxes, max depth",even(...args));

// Exact choice of m on the even residue classes.
function legendre(n,m){
    let a=((22*n-4*(m**3%512)**2)%512+512)%512;
    if(!a || a==256)return false; // need at least 3 bits after division by powers of four
    while(a%4==0)a/=4;
    return a%8!=7;
}
function moves(n,m,p){
    for(let i=0;i<p;i++)if((i*i+22*n-4*(m%p)**6)%p==0)return i?2:1;
    return 0;
}
function residueTable(q,C){
    const period=256*5*q, counts={};
    let bound=0n;
    for(let n=2;n<period;n+=2){
        if(n%64==0 || (q==3&&n%3==1))continue;
        let m=0;
        while(!(legendre(n,m)&&moves(n,m,5)&&moves(n,m,q)==2&&
                (q==3?m%11!=0:m%11==0))){
            m+=q==3?1:11;check(m<=616);
        }
        const num=4n*BigInt(m)**6n*BigInt(1+C*C);
        const cutoff=(num+21n)/22n;
        if(cutoff>bound)bound=cutoff;
        if(q==3 && cutoff>36000000n){
            check(n%16==0);
            const hi=({2:142000000,194:142000000,26:26000000,218:26000000,234:6000000})[n/16];
            check(hi && cutoff<=16n*BigInt(hi));
        }
        counts[m]=(counts[m]||0)+1;
    }
    console.log("q,period,max threshold",q,period,bound.toString(),"counts by m",counts);
}
residueTable(3,8);residueTable(17,18);
// Compute a certified list of everything left in the even class 1 mod 3.
const fs=require("node:fs"), path=require("node:path");
const S={"7":[13,9],"47":[13,8],"53":[10,9],"61":[11,8],"73":[11,10],"79":[15,9],"83":[15,13],"137":[48,16],"149":[24,12],"181":[32,16],"241":[48,12]};
const primes=Object.keys(S).map(Number);
for(const p of primes)for(let i=2;i*i<=p;i++)check(p%i!=0);
const squares={};
for(let p of primes)squares[p]=new Set(Array.from({length:p-1},(_,i)=>(i+1)**2%p));
let remaining=[], maxBound=0, calls=0;
for(let a=4;a<3840;a+=6)if(a%64!=0){
    const candidates=[];
    for(let m=1;m<=130;m++)if(m%3&&m%11&&legendre(a,m)&&moves(a,m,5))
        candidates.push(m);
    const rows=primes.map(p=>{
        const cut=Array(p).fill(Infinity);
        for(let m of candidates){
            const C=S[p][moves(a,m,5)-1];
            const num=4n*(1n+BigInt(C)**2n)*BigInt(m)**6n;
            const cap=(num+21n)/22n;
            if(cap>BigInt(Number.MAX_SAFE_INTEGER))continue;
            const threshold=Number(cap);
            for(let j=0;j<p;j++){
                const v=4*(m%p)**6-22*j;
                check(Number.isSafeInteger(v));
                if(squares[p].has((v%p+p)%p))cut[j]=Math.min(cut[j],threshold);
            }
        }
        return {p,cut};
    });
    const bound=Math.min(...rows.map(({cut})=>Math.max(...cut)));
    check(Number.isSafeInteger(bound)&&bound<2e13);
    maxBound=Math.max(maxBound,bound);
    // Below bound, split into intervals. A residue with cutoff <= lo
    // already works throughout the current interval. Keep the others.
    for(let lo=36000001;lo<bound;lo*=2){
        const hi=Math.min(bound-1,2*lo-1);
        const lists=rows.map(({p,cut})=>{
            const keep=[];for(let i=0;i<p;i++)if(cut[i]>lo)keep.push(i);
            return {p,cut,keep};
        }).sort((a,b)=>a.keep.length*b.p-b.keep.length*a.p);
        function visit(v,stride,j){
            calls++;
            if(v>hi)return;
            if(j==lists.length || stride*lists[j].p>hi-lo || stride>hi/4096){
                for(let n=v;n<=hi;n+=stride){
                    if(lists.every(({p,cut})=>n<cut[n%p]))remaining.push(n);
                }
                return;
            }
            const {p,keep}=lists[j], h=inv(stride%p,p);
            for(let r of keep){
                const k=(((r-v%p)*h)%p+p)%p;
                visit(v+k*stride,stride*p,j+1);
            }
        }
        visit(lo+((a-lo%3840+3840)%3840),3840,0);
    }
}
remaining.sort((a,b)=>a-b);
check(new Set(remaining).size==remaining.length);
console.log({maxBound,calls,count:remaining.length,last:remaining.at(-1)});
fs.writeFileSync(path.join(__dirname,"A273568-candidates.txt"),remaining.join("\n")+"\n");

// Eight, twelve or eighteen nontrivial choices need not be enumerated
// independently. Use the same transported null line on every parallel edge.
function transport(A,F,p){
    const keys=new Map(F.keys.map((k,i)=>[k,i]));
    const out=F.dirs.map(v=>keys.get(key(mul(A,v),p)));
    check(!out.includes(undefined)&&new Set(out).size==p+1);
    return out;
}
function grid(r,required5,C){
    const U=rotations(3), V=rotations(5), W=rotations(r);
    const {reps,lifts}=labels(1,false);
    const matrices=[I,...U.R].map((A,i)=>{
        const v=transport(A,V,5);
        return [I,...V.R].map((_,j)=>{
            const B=j?V.R[v[j-1]]:I;
            const AB=mm(B,A),w=transport(AB,W,r);
            return [I,...W.R].map((_,k)=>{
                const D=k?W.R[w[k-1]]:I;
                return [mm(D,AB),(i?3:1)*(j?5:1)*(k?r:1)];
            });
        });
    });
    function layout(x){
        return matrices.map(plane=>plane.map(row=>row.map(([A,H])=>{
            const next=mod(sc(mul(A,x),inv(H%11,11)),11);
            return [lifts(next).map(B=>mm(B,A)),H];
        })));
    }
    const layouts=new Map(reps.map(x=>[x,layout(x)]));
    return faces(reps,(v,x,i,j,len)=>{
        const M=layouts.get(v);
        function fails(a,b,c){
            let [rows,h]=M[a][b][c];
            return !rows.some(T=>testBox(T,x,I,i,j,h,C,len));
        }
        if(!fails(0,0,0))return true;
        for(let a=1;a<=4;a++)if(fails(a,0,0)){
            const bad=(b,c)=>fails(0,b,c)&&fails(a,b,c);
            const opts=[];
            for(let c=1;c<=r+1;c++)if(bad(0,c))opts.push(c);
            if(opts.length<2)continue;
            const previous=[];
            for(let b=1;b<=6;b++)if(bad(b,0)){
                const z=opts.filter(c=>bad(b,c));
                if(z.length<2)continue;
                if(required5==1||previous.some(w=>w.filter(c=>z.includes(c)).length>=2))
                    return false;
                previous.push(z);
            }
        }
        return true;
    });
}
for(let p of primes)for(let k=1;k<=2;k++){
    console.log("grid",p,k,S[p][k-1],grid(p,k,S[p][k-1]));
}
const given=fs.readFileSync(path.join(__dirname,"A273568-witnesses.txt"),"utf8").trim().split(/\r?\n/);
check(given.length==remaining.length);
given.forEach((line,i)=>{
    const row=line.split(" ").map(BigInt);
    check(row.length==6);
    const [n,w,x,y,z,m]=row;
    check(n==BigInt(remaining[i])&&x>=0n&&y>=0n&&z>=0n&&m>=0n);
    check(w*w+x*x+y*y+z*z==n&&w+x+2n*y-4n*z==2n*m**3n);
});
console.log("Direct witnesses for leftover inputs independently verified:",given.length);

// Odd-input certificate. Given D^2 | N, begin with V=D*X.
// Apply any listed matrix of denominator D. Every result is integral.
function squareFactor(p,power,t,C){
    const {reps,lifts}=labels(t,true);
    const A=[I.map(a=>sc(a,p)),...rotations(p).R];
    let B=[I],H=1;
    for(let i=0;i<power;i++){
        B=B.flatMap(U=>A.map(V=>mm(V,U)));H*=p;
    }
    const layout=new Map(reps.map(v=>{
        let rows=[];
        for(const M of B){
            const label=mod(sc(mul(M,v),inv(H%11,11)),11);
            for(const P of lifts(label))rows.push(mm(P,M));
        }
        return [v,rows];
    }));
    return faces(reps,(v,x,i,j,len)=>layout.get(v).some(A=>testBox(A,x,I,i,j,H,C,len)));
}
const plist=[];
let numer=1n,denom=1n,boxes=0;
for(let p=5;p<500;p+=6){
    let prime=true;
    for(let k=2;k*k<=p;k++)if(p%k==0)prime=false;
    if(!prime||p==11)continue;
    const pow=[5,17,29,41].includes(p)?2:1;
    for(let t of [0,1])boxes+=squareFactor(p,pow,t,8)[0];
    plist.push(p);
    numer*=BigInt(p+1);denom*=BigInt(2*p);
}
console.log("odd primes",plist,plist.length,"boxes",boxes,"ratio",Number(numer)/Number(denom));
console.log("largest D",Math.max(...plist.map(p=>[5,17,29,41].includes(p)?p*p:p)));
