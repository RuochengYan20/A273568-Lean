// Use the proved shared-mask implementation for the largest triple family.
const fs=require('fs')
for(let i=0;i<12;i++){
 const f='A273568Tripleq29x'+i+'.lean'
 const prev=fs.readFileSync(f,'utf8')
 if(!prev.startsWith('import A273568TripleMoves29'))throw Error('run generate-triples.js 29 first')
 const out='import A273568TripleFast\n'+prev.replaceAll(':= by decide +kernel',':= by rw [speed]; decide +kernel')
 fs.writeFileSync(f,out)
}
