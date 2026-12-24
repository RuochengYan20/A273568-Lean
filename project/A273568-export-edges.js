"use strict";
require("node:fs").writeFileSync("A273568-cycle-data.txt","");require("node:fs").writeFileSync("odd-edges.ndjson","");

// Run with node A273568-export-cycles.js. All geometric comparisons are exact integer tests.
// The option --alternate changes the canonicalization of successor labels.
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
function collectStates(primes,t,C,maxDepth,req){
    check(t===1 && C===8 && req.length===primes.length);
    check(primes.reduce((a,b)=>a*b,1)<=10005 && maxDepth<=4);
    const {reps,lifts}=labels(t,true);
    const collection=new Map();
    const F=primes.map(p=>rotations(p)), indices=F.map(G=>new Map(G.keys.map((s,i)=>[s,i])));
    let ways=1;
    const strides=primes.map(p=>{let step=ways;ways*=p+2;return step});
    const matrices=[I],denoms=[1];
    // A nonzero digit a at prime p means transport original line a-1
    // by the earlier product M and use the matrix for its image.
    function matrix(id){
        if(matrices[id])return matrices[id];
        let k=primes.length-1;
        while(id<strides[k])k--;
        const a=Math.floor(id/strides[k]), prev=id%strides[k],p=primes[k], G=F[k];
        const M=matrix(prev);
        let b=indices[k].get(key(mul(M,G.dirs[a-1]),p));check(b!==undefined);
        denoms[id]=denoms[prev]*p;
        return matrices[id]=mm(G.R[b],M);
    }
    check(ways<1e7);let nbox=0;
    for(let rep of reps){
        const info=[],stamp=new Int32Array(ways),mark=new Uint8Array(ways);
        const last=primes.length-1;
        const maskstamp=new Int32Array(strides[last]),mask=new Int32Array(strides[last]);
        const ix=primes.map((p,k)=>new Int32Array(req.slice(0,k).reduce((a,v)=>a*(v+1),1)));
        const all=(1<<(primes[last]+1))-1;
        check(primes[last]<=29);
        let X,Y,Z,i1,j1,len;
        function failed(id){
            if(stamp[id]==nbox)return mark[id];
            stamp[id]=nbox;
            if(!info[id]){
                let M=matrix(id),H=denoms[id],r=mod(sc(mul(M,rep),inv(H%11,11)),11);
                info[id]=lifts(r).map(P=>mm(P,M));
            }
            let rows=info[id],H=denoms[id];
            for(let b=0;b<rows.length;b++){
                let T=rows[b],z=lo(T[3]);
                
                if(z>=0&&enough(z,H)&&lo(T[2])>=0&&(lo(T[0])>=0||lo(T[1])>=0)){
                    mark[id]=0;return 0;
                }
            }
            mark[id]=1;return 1;
        }
        function enough(z,H){
            const lhs=C*C*z*z, rhs=16*H*H*len;
            if(Number.isSafeInteger(lhs)&&Number.isSafeInteger(rhs))return lhs>=rhs;
            check(Number.isSafeInteger(C*z));
            return BigInt(C*z)**2n >= BigInt(4*H)**2n*BigInt(len);
        }
        function lo(v){return v[0]*X+v[1]*Y+v[2]*Z-Math.abs(v[i1])-Math.abs(v[j1]);}

        // At the last subdivision record every surviving choice of lines.
        const choices=primes.map(()=>[]);
        const states=new Set();
        let final=false;
        function extend(){
            if(!final)return true;
            const key=choices.map(a=>a.join(",")).join("/");
            states.add(key);
            return false;
        }
        // Prefix vertices are all uncertified. At a leaf enumerate every
        // admissible failed grid. Higher up, one such grid forces subdivision.
        function possible(k){
            const ids=ix[k],size=ids.length,h=strides[k],p=primes[k];

            if(k==last){
                let b=all;
                for(let j=0;j<size;j++){
                    let id=ids[j];
                    if(maskstamp[id]!=nbox){
                        maskstamp[id]=nbox;
                        let m=0;
                        for(let a=1;a<=p+1;a++)if(failed(id+a*h))m|=1<<(a-1);
                        mask[id]=m;
                    }
                    b &=mask[id];
                    if(req[k]==1?b==0:(b&(b-1))==0)return false;
                }
                for(let a=1;a<=p+1;a++)if(b&(1<<(a-1))){
                    if(req[k]===1){choices[k]=[a];if(extend())return true;continue;}
                    for(let c=1;c<a;c++)if(b&(1<<(c-1))){
                        choices[k]=[a,c];
                        if(extend())return true;
                    }
                }
                return false;
            }
            const out=ix[k+1];
            for(let j=0;j<size;j++)out[j]=ids[j];
            let prev=[];
            outer:for(let a=1;a<=p+1;a++){
                for(let j=0;j<size;j++){
                    const id=ids[j]+a*h;
                    if(!failed(id))continue outer;
                    out[size+j]=id;
                }
                if(req[k]==1){choices[k]=[a];if(possible(k+1))return true;continue;}
                for(let b of prev){
                    choices[k]=[a,b];
                    for(let j=0;j<size;j++)out[2*size+j]=ids[j]+b*h;
                    if(possible(k+1))return true;
                }
                prev.push(a);
            }
            return false;
        }
        function box(x,i,j,g){
            nbox++;
            X=x[0];Y=x[1];Z=x[2];i1=i;j1=j;
            len=4**g+(Math.abs(x[i])+1)**2+(Math.abs(x[j])+1)**2;
            final=g===maxDepth;
            if(!failed(0)||!possible(0))return true;
            check(g<maxDepth);
            for(let a of [-1,1])for(let b of [-1,1]){
                let w=sc(x,2);w[i]+=a;w[j]+=b;
                if(!box(w,i,j,g+1))return false;
            }
            return true;
        }
        for(let k=0;k<3;k++)for(let a of [-1,1])
            if(!box(sc(I[k],a),(k+1)%3,(k+2)%3,0))return false;

        collection.set(rep.join(),Array.from(states.keys()));
    }

    return collection;
}

function canonicalGraph(primes,collection,req){
    const F=primes.map(rotations);
    const group=permutations.filter(P=>P[0][0]!==0);
    if(process.argv.includes("--alternate"))group.reverse();
    const targets=new Map(), reps=[];
    for(let [rep] of collection){
        let a=rep.split(",").map(Number);
        for(let P of group)targets.set(mod(mul(tr(P),a),11).join(),[reps.length,P]);
        reps.push(a);
    }
    check(targets.size===132);
    // The key consists of a mod-11 orbit representative and one digit for
    // each prime. A two-line digit encodes the larger index first.
    const strides=[];let ways=1;
    const eCodes=F.map(({R},k)=>{
        const p=primes[k], B=p+1;
        strides.push(ways);
        ways*=req[k]==1?B:B*B;
        const values=[];
        for(let i=0;i<B;i++)for(let j=0;j<=(req[k]===2?i-1:0);j++){
            const list=req[k]===2?[i,j]:[i];
            values[i+j*B]=list;
        }
        return values;
    });
    check(Number.isSafeInteger(ways*reps.length));
    function code(a,b,k){return b===undefined?a:Math.max(a,b)+(primes[k]+1)*Math.min(a,b);}
    function decode(v,k){
        return eCodes[k][Math.floor(v/strides[k])%((primes[k]+1)**req[k])];
    }
    const lineMap=(A,k)=>F[k].dirs.map(d=>{
        let j=F[k].keys.indexOf(key(mul(A,d),primes[k]));check(j>=0);return j;
    });
    const table=reps.map(v=>F.map(({R},k)=>R.map(A=>{
        const p=primes[k],image=tr(A).find(r=>r.some(x=>x%p));
        const residue=mod(sc(mul(A,v),inv(p%11,11)),11);
        const [label,P]=targets.get(residue.join());
        check(same(mod(mul(P,residue),11),reps[label]));
        const M=mm(P,A);
        const reverse=F[k].keys.indexOf(key(mul(P,image),p));check(reverse>=0);
        const changes=F.map((f,j)=>{
            if(j===k)return null;
            const map=lineMap(M,j);
            return eCodes[j].map(list=>code(map[list[0]],map[list[1]],j)*strides[j]);
        });
        return {M,reverse,changes,base:label*ways};
    })));
    let S=new Set();
    let r=0;
    for(let [,list] of collection){
        for(let line of list){
            let id=r*ways;
            line.split("/").forEach((pair,k)=>{
                const a=pair.split(",").map(v=>Number(v)-1);
                id+=code(a[0],a[1],k)*strides[k];
            });
            check(Math.floor(id/ways)===r);
            check(decodeAll(id)===line,"state encoding");
            S.add(id);
        }
        r++;
    }
    function decodeAll(id){
        return primes.map((_,k)=>decode(id,k).map(a=>a+1).join(",")).join("/");
    }
    // Remove the second line in coordinate k, leaving a covering key
    // that can be looked up even though the new second line is unknown.
    function project(id,k,a){
        return id-decodeValue(id,k)*strides[k]+a*strides[k];
    }
    function decodeValue(id,k){
        return Math.floor(id/strides[k])%((primes[k]+1)**req[k]);
    }
    function moved(id,k,a){
        const t=table[Math.floor(id/ways)][k][a];
        let result=t.base+t.reverse*strides[k];
        for(let i=0;i<primes.length;i++)if(i!=k)result+=t.changes[i][decodeValue(id,i)];
        return result;
    }
    const original=S.size;
    let rounds=0,index;
    // A state survives only if every specified line can be used
    // and the resulting partial state has a surviving completion.
    do{
        rounds++;
        index=primes.map(()=>new Map());
        for(let id of S)for(let k=0;k<primes.length;k++)for(let a of decode(id,k)){
            const label=project(id,k,a);
            index[k].set(label,index[k].has(label)?-1:id);
        }
        let old=S.size;
        nodes:for(let id of S)for(let k=0;k<primes.length;k++)for(let a of decode(id,k)){
            if(!index[k].has(moved(id,k,a))){S.delete(id);continue nodes;}
        }
        if(S.size===old)break;
    }while(true);
    const ambiguous=primes.map((_,k)=>Array.from(S).filter(id=>decode(id,k).some(a=>index[k].get(moved(id,k,a))===-1)).length);
    console.log("graph",primes.join(),req.join(),original,S.size,rounds,ambiguous.join());
    if(!S.size)return true;
    // Choose a split prime for which the next state is determined.
    const k=primes.findIndex((_,i)=>req[i]===2&&!ambiguous[i]);
    if(k<0)return false;
    const arcs=[], circ=[];const p=BigInt(primes[k]),seen=new Set(),norms=new Set();
    const abs=a=>a<0n?-a:a;
    function gcd(a,b){return b===0n?abs(a):gcd(b,a%b);}
    function cross(x,y){return [x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0]];}
    // Follow directed edges, always taking the other line at the
    // target. Ignore a path entering a previously processed component.
    let cycles=0,maximum=0n;
    for(let start of S)for(let line of decode(start,k)){
        let id=start,a=line;
        const path=[],at=new Map(), keys=[];
        while(true){
            const mark=id*(primes[k]+1)+a;check(Number.isSafeInteger(mark));
            if(seen.has(mark)){
                if(!at.has(mark))break;
                let M=I.map(row=>row.map(BigInt)),H=1n;
                for(let j=at.get(mark);j<path.length;j++){M=mm(path[j].map(row=>row.map(BigInt)),M);H*=p;}
                cycles++;circ.push(keys.slice(at.get(mark)));
                // Squaring handles orientation reversing signed permutations.
                const W=mm(M,M), D=H*H;
                check(same(mm(tr(W),W),I.map(r=>r.map(x=>BigInt(x)*D*D))));
                check(dot(W[0],cross(W[1],W[2]))===D**3n);
                check((W[0][0]+W[1][1]+W[2][2])%p!==0n,"integral trace");
                const T=W.map((row,i)=>row.map((x,j)=>i===j?x-D:x));
                let axis;
                for(let i=0;i<3;i++){
                    let b=cross(T[i],T[(i+1)%3]);
                    if(b.some(x=>x!==0n)){axis=b;break;}
                }
                if(!axis)return false;
                check(mul(T,axis).every(x=>x===0n));
                const divisor=gcd(axis[0],gcd(axis[1],axis[2]));
                axis=axis.map(x=>x/divisor);
                const norm=dot(axis,axis);
                                const rs=T.map((r,i)=>[r,T[(i+1)%3]]).find(([r,s])=>cross(r,s).some(x=>x!==0n));
                require("node:fs").appendFileSync("A273568-cycle-data.txt", [p,D,...W.flat(),...axis,...rs.flat(),divisor].join(" ")+"\n");
                norms.add(String(norm));
                if(norm>maximum)maximum=norm;
                break;
            }
            seen.add(mark);at.set(mark,path.length);
            const t=table[Math.floor(id/ways)][k][a];
            keys.push(mark);path.push(t.M);
            id=index[k].get(moved(id,k,a));check(S.has(id));
            const d=decode(id,k);
            check(d.includes(t.reverse));a=d.find(j=>j!==t.reverse); arcs.push([mark,id*(primes[k]+1)+a,t.M]);
        }
    }
    console.log("cycles",cycles,"prime",primes[k],"distinct norms",norms.size,"maximum",String(maximum));
    require("node:fs").appendFileSync("odd-edges.ndjson",JSON.stringify({primes,req,k,arcs,circ})+"\n");check(cycles>0 && seen.size===2*S.size);
    return maximum<=131205n;
}

function residueCoverage(){
    const primes=[3,5,17,19,23,29];
    const period=primes.reduce((x,y)=>x*y,1);
    const moves=primes.map(p=>Array.from({length:p},(_,a)=>{
        const row=new Uint8Array(46);
        for(let m=1;m<=45;m++){
            const v=4*(m%p)**6-22*a;
            for(let i=0;i<p;i++)if((i*i-v)%p===0)row[m]=i?2:1;
        }
        return row;
    }));
    check(period===3231615);
    const count=Array(46).fill(0);
    for(let a=0;a<period;a++){
        const [A,B,F,G,J,K]=primes.map((p,i)=>moves[i][a%p]);
        let m=1;
        for(;m<=45;m++)if(m%11 && A[m] && B[m]){
            let c=(F[m]===2)+(G[m]===2)+(J[m]===2)+(K[m]===2);
            if(c>=2 || (c>=1 && A[m]===2 && B[m]===2))break;
        }
        check(m<=45,"missed class "+a);
        count[m]++;
    }
    check(260n*45n**6n<=22n*100000000000n);
    check(22n*100000000000n-4n*45n**6n>131205n);
    console.log("Residues checked",period,"first suitable m histogram",count);
}
residueCoverage();

const extra=[17,19,23,29];
for(let i=0;i<extra.length;i++){
    const L=[3,5,extra[i]],R=[2,2,2];
    check(canonicalGraph(L,collectStates(L,1,8,4,R),R),"triple "+L);
    for(let j=i+1;j<extra.length;j++){
        const P=[...L,extra[j]],S=[1,1,2,2];
        check(canonicalGraph(P,collectStates(P,1,8,3,S),S),"quadruple "+P);
    }
}
console.log("All ten odd-input cycle checks passed.");
