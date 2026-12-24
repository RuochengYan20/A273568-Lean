// One 16-bit pair per normalized vector. Lean ignores hints when no root exists.
const fs=require('fs')
for(const arg of process.argv.slice(2)){
 const p=Number(arg)
 const s=fs.readFileSync('A273568PanelMoves'+p+'.lean','utf8')
 const D=JSON.parse(s.split(' := [')[1].split(']')[0].replaceAll('(','[').replaceAll(')',']').replace(/^/,'[')+']')
 const sq=new Set(Array.from({length:p-1},(_,i)=>(i+1)**2%p))
 function pair(x,y,z){
  if(!sq.has((p-(x*x+y*y+z*z)%p)%p))return 0n
  const good=[]
  D.forEach(([a,b,c],i)=>{if((a*x+b*y+c*z)%p==0)good.push(i)})
  if(good.length!=2)throw Error([x,y,z])
  return BigInt(good[0]+good[1]*256)
 }
 function row(x,y){
  let h=0n
  for(let z=p-1;z>=0;z--)h=h*65536n+pair(x,y,z)
  return h
 }
 const t=D.reduceRight((v,[a,b,c])=>v*16777216n+BigInt(a+256*b+65536*c),0n)
 const top=row(0,1)+(pair(0,0,1)<<BigInt(16*p))
 const L=Array.from({length:p},(_,i)=>'('+i+',0x'+row(1,i).toString(16)+')')
 const head='import A273568PanelMoves'+p+'\nimport A273568Probes\nnamespace Sun273568.Panels\nset_option maxHeartbeats 70000000\nset_option maxRecDepth 18000\ndef packed'+p+' : Nat := 0x'+t.toString(16)+'\ndef first'+p+' : Nat := 0x'+top.toString(16)+'\n'
 let out=head
 if(p<149){
  out+='def hints'+p+' : List (Nat × Nat) := ['+L.join(',\n')+']\ntheorem proof'+p+' : checkSupply '+p+' ds'+p+' packed'+p+' first'+p+' hints'+p+' = true := by decide +kernel\n'
 }else{
  out+='private theorem join'+p+' {a b : List (Nat × Nat)} (ha : checkRows '+p+' packed'+p+' a = true) (hb : checkRows '+p+' packed'+p+' b = true) : checkRows '+p+' packed'+p+' (a++b) = true := by\n  induction a with\n  | nil => exact hb\n  | cons f a ih =>\n    obtain ⟨i,h⟩ := f\n    rw [checkRows,Bool.and_eq_true] at ha\n    rw [List.cons_append,checkRows,Bool.and_eq_true]\n    exact ⟨ha.1,ih ha.2⟩\n'
  const ids=[]
  for(let j=0;j<p;j+=12){
   const id='seg'+p+'_'+j
   ids.push(id)
   out+='def '+id+' : List (Nat × Nat) := ['+L.slice(j,j+12).join(',\n')+']\ntheorem ok'+id+' : checkRows '+p+' packed'+p+' '+id+' = true := by decide +kernel\n'
  }
  out+='def hints'+p+' := '+ids.join(' ++ ')+'\ntheorem proof'+p+' : checkSupply '+p+' ds'+p+' packed'+p+' first'+p+' hints'+p+' = true := by\n  simp only [checkSupply,Bool.and_eq_true]\n  refine ⟨⟨⟨⟨?_,?_⟩,?_⟩,?_⟩,?_⟩\n'+'  · decide +kernel\n'.repeat(4)+'  · exact '+ids.map(id=>'ok'+id).reduce((a,b)=>'(join'+p+' '+a+' '+b+')')+'\n'
 }
 fs.writeFileSync('A273568Probe'+p+'.lean',out+'end Sun273568.Panels\n')
}
