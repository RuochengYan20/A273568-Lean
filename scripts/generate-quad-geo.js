'use strict'
// Generates ultra-fast Lean 4 geometric coverage certificates for quad families (1, 2, 3, 5, 6, 8)
// targeting A273568QuadFastGeo.lean.
const fs = require('node:fs')
const assert = require('node:assert/strict')

const dot = (x, y) => x[0]*y[0] + x[1]*y[1] + x[2]*y[2]
const sc = (x, a) => x.map(b => a * b)
const mul = (A, x) => A.map(r => dot(r, x))
const I = [[1,0,0],[0,1,0],[0,0,1]]
const tr = A => [0,1,2].map(i => A.map(r => r[i]))
const mm = (A, B) => A.map(row => tr(B).map(col => dot(row, col)))
const mod = (x, p) => x.map(v => ((v % p) + p) % p)
const same = (x, y) => x.join() === y.join()
const lsb = m => 31 - Math.clz32(m & -m)
const popcnt = x => {
  x = x - ((x >>> 1) & 0x55555555)
  x = (x & 0x33333333) + ((x >>> 2) & 0x33333333)
  return (((x + (x >>> 4)) & 0x0f0f0f0f) * 0x01010101) >>> 24
}

function inv(x, p) {
  const xm = ((x % p) + p) % p
  for (let i = 1; i < p; i++) if ((xm * i) % p === 1) return i
  throw Error(`nonunit ${x} mod ${p}`)
}
function key(v, p) {
  const first = v.find(x => ((x % p) + p) % p !== 0)
  return mod(sc(v, inv(first, p)), p).join()
}

const matrix = [[1,1,2,-4],[-1,1,4,2],[-2,-4,1,-1],[4,-2,1,1]]
const u = matrix[0], L = u.map((_, i) => matrix.slice(1).map(a => a[i]))
const permutations = []
for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++) if (i !== j)
  for (const a of [-1, 1]) for (const b of [-1, 1]) for (const c of [-1, 1])
    permutations.push([sc(I[i], a), sc(I[j], b), sc(I[3-i-j], c)])

function labels(t, odd) {
  const group = permutations.filter(P => !odd || P[0][0] !== 0)
  const seen = new Set(), reps = []
  for (let a = 0; a < 11; a++) for (let b = 0; b < 11; b++) for (let c = 0; c < 11; c++) {
    const x = [a, b, c]
    if ((dot(x, x) + t * t) % 11 || seen.has(x.join())) continue
    reps.push(x)
    for (const P of group) seen.add(mod(mul(P, x), 11).join())
  }
  return { reps }
}

const rotCache = new Map()
function rotations(p) {
  if (rotCache.has(p)) return rotCache.get(p)
  let root = 0; while ((root + 1) ** 2 <= p) root++
  const R = [], keys = []
  for (let a = 0; a * a <= p; a++) for (let b = -root; b * b <= p; b++) if (a*a + b*b <= p)
  for (let c = -root; c * c <= p; c++) if (a*a + b*b + c*c <= p)
  for (let d = -root; d * d <= p; d++) {
    if (a*a + b*b + c*c + d*d !== p) continue
    const A = [
      [p - 2*(c*c + d*d), 2*(b*c - a*d), 2*(b*d + a*c)],
      [2*(b*c + a*d), p - 2*(b*b + d*d), 2*(c*d - a*b)],
      [2*(b*d - a*c), 2*(c*d + a*b), p - 2*(b*b + c*c)]
    ]
    if (!A.every((r, i) => same(mod(r, 2), I[i]))) continue
    const rows = A.filter(r => r.some(x => x % p))
    if (!rows.length) continue
    const k = key(rows[0], p)
    if (keys.includes(k)) continue
    keys.push(k); R.push(A)
  }
  assert.equal(keys.length, p + 1)
  const dirs = keys.map(s => s.split(',').map(Number))
  const res = { R, keys, dirs }
  rotCache.set(p, res)
  return res
}

const { reps } = labels(1, true)
const signed = permutations.filter(A => A[0][0])

function applySignJS(s, M) {
  const neg = v => [-v[0], -v[1], -v[2]]
  const r0 = (s & 1) ? neg(M[0]) : M[0].slice()
  const r1 = (s & 2) ? M[2].slice() : M[1].slice()
  const r2 = (s & 2) ? M[1].slice() : M[2].slice()
  return [r0, (s & 4) ? neg(r1) : r1, (s & 8) ? neg(r2) : r2]
}
const signCodeMap = new Map()
for (let s = 0; s < 16; s++) {
  signCodeMap.set(JSON.stringify(applySignJS(s, I)), s)
}
assert.equal(signCodeMap.size, 16)
for (const B of signed) assert(signCodeMap.has(JSON.stringify(B)))

const orientations = new Map()
function orient(x) {
  const k = x.join()
  if (!orientations.has(k)) orientations.set(k, signed.filter(P => {
    const r = mul(P, x)
    return (dot(L[0], r) + 1) % 11 === 0 && (dot(L[1], r) + 1) % 11 === 0 &&
           (dot(L[2], r) + 2) % 11 === 0 && (dot(L[3], r) - 4) % 11 === 0
  }))
  return orientations.get(k)
}

const CASES = {
  1: [1, 17, 19],
  2: [2, 17, 23],
  3: [3, 17, 29],
  5: [5, 19, 23],
  6: [6, 19, 29],
  8: [8, 23, 29],
}

const FACES = [
  { name: 'PosX', axis: 0, sign: 1, b: [1,0,0], r: [0,1,1] },
  { name: 'NegX', axis: 0, sign: -1, b: [-1,0,0], r: [0,1,1] },
  { name: 'PosY', axis: 1, sign: 1, b: [0,1,0], r: [1,0,1] },
  { name: 'NegY', axis: 1, sign: -1, b: [0,-1,0], r: [1,0,1] },
  { name: 'PosZ', axis: 2, sign: 1, b: [0,0,1], r: [1,1,0] },
  { name: 'NegZ', axis: 2, sign: -1, b: [0,0,-1], r: [1,1,0] },
]

const lowBig = n => (1n << BigInt(n)) - 1n
const laneBig = (w, n, i) => i === 0 ? lowBig(w * n) : (lowBig(w) << BigInt(w * (i - 1)))
function repeatBitsBig(w, m, k) {
  let u = m
  for (let t = 0; t < k; t++) u = u | (u << BigInt(w * (1 << t)))
  return u
}
const writeIfChanged = (file, content) => {
  if (!fs.existsSync(file) || fs.readFileSync(file, 'utf8') !== content) {
    fs.writeFileSync(file, content)
  }
}
const hex = n => '0x' + n.toString(16)
const tupVec = v => `(${v[0]},${v[1]},${v[2]})`
const tupMat = M => `(${tupVec(M[0])},${tupVec(M[1])},${tupVec(M[2])})`

function buildNatBTree(depth, arr, prefix = 0) {
  if (depth === 0) return `(.leaf ${arr[prefix] !== undefined ? hex(arr[prefix]) : '0'})`
  const bit = 1 << (depth - 1)
  const l = buildNatBTree(depth - 1, arr, prefix)
  const r = buildNatBTree(depth - 1, arr, prefix | bit)
  if (l === '(.leaf 0)' && r === '(.leaf 0)') return '(.leaf 0)'
  return `(.node ${l} ${r})`
}

function buildEntryBTree(depth, fn, prefix = 0) {
  if (depth === 0) return `(.leaf ${fn(prefix)})`
  const bit = 1 << (depth - 1)
  return `(.node ${buildEntryBTree(depth - 1, fn, prefix)} ${buildEntryBTree(depth - 1, fn, prefix | bit)})`
}

function rowsToMaskBig(rows, P, Q) {
  let m = 0n
  for (let t = 0; t < 24; t++) {
    for (let k = 0; k < P; k++) {
      const v = rows[t * P + k]
      for (let l = 0; l < Q; l++) {
        if (!(v & (1 << l))) m |= 1n << BigInt(24 * (P * l + k) + t)
      }
    }
  }
  return m
}

function pruneSel(sel, prev, finalR) {
  if (sel.length <= 1) return sel
  // Exact set of bits cleared at this node: need[row] = prev[row] & ~finalR[row]
  const need = new Uint32Array(prev.length)
  let remBits = 0
  for (let i = 0; i < prev.length; i++) {
    need[i] = prev[i] & ~finalR[i]
    if (need[i]) remBits += popcnt(need[i])
  }
  if (remBits === 0) return []
  // Backward pass first (O(N), fast), then greedy if still > 60
  const cov = new Uint32Array(prev.length)
  const back = []
  for (let idx = sel.length - 1; idx >= 0; idx--) {
    const c = sel[idx]
    const rows = c.rows, mask = c.mask
    let useful = false
    for (let t = 0; t < rows.length; t++) {
      const r = rows[t]
      if ((need[r] & ~cov[r]) & mask) { useful = true; break }
    }
    if (useful) {
      back.push(c)
      for (let t = 0; t < rows.length; t++) {
        const r = rows[t]
        cov[r] |= need[r] & mask
      }
    }
  }
  back.reverse()
  // Second pass: greedy set-cover over `back` to shrink further
  if (back.length <= 20) return back
  const rem = need.slice()
  const chosen = []
  const usedIdx = new Uint8Array(back.length)
  let left = remBits
  while (left > 0) {
    let best = -1, bestGain = 0
    for (let i = 0; i < back.length; i++) {
      if (usedIdx[i]) continue
      const c = back[i], rows = c.rows, mask = c.mask
      let gain = 0
      for (let t = 0; t < rows.length; t++) {
        const hit = rem[rows[t]] & mask
        if (hit) gain += popcnt(hit)
      }
      if (gain > bestGain) { bestGain = gain; best = i }
    }
    assert(best >= 0 && bestGain > 0)
    usedIdx[best] = 1
    const c = back[best]
    chosen.push(c)
    for (let t = 0; t < c.rows.length; t++) {
      rem[c.rows[t]] &= ~c.mask
    }
    left -= bestGain
  }
  return chosen
}

function generateFamily(famId) {
  const [fam, p, q] = CASES[famId]
  assert(fam !== undefined)
  const P = p + 1, Q = q + 1, pr = [3, 5, p, q], H = 15 * p * q
  const A = pr.map(rotations)
  const full = (1 << Q) - 1
  const idx = A.map(G => new Map(G.keys.map((s, i) => [s, i])))

  // 1. Precompute MaskTable (including tabBar and fullMask for 60x faster fastSparse!)
  const w = 24 * P
  const tabL = Array.from({ length: Q + 1 }, (_, l) => laneBig(w, Q, l))
  const tabK = Array.from({ length: P + 1 }, (_, k) => repeatBitsBig(w, laneBig(24, P, k), 5))
  const tabIJ = Array(35).fill(0n)
  for (let j = 0; j <= 6; j++) for (let i = 0; i <= 4; i++) {
    tabIJ[j * 5 + i] = repeatBitsBig(24, laneBig(4, 6, j) & repeatBitsBig(4, laneBig(1, 4, i), 3), 10)
  }
  const tabBar = Array(P).fill(0n)
  for (let a = 1; a < P; a++) {
    tabBar[a] = repeatBitsBig(w, lowBig(24 * (P - a)), 5)
  }
  const fullMaskBig = lowBig(w * Q)

  // 2. Grow base matrices
  const mats = []
  function grow(j, M, h, ds, mass) {
    if (j < 4) {
      grow(j + 1, M, h, ds.concat(0), mass * (pr[j] + 1))
      for (let a = 0; a <= pr[j]; a++) {
        const b = idx[j].get(key(mul(M, A[j].dirs[a]), pr[j]))
        assert(b !== undefined)
        grow(j + 1, mm(A[j].R[b], M), h * pr[j], ds.concat(a + 1), mass)
      }
      return
    }
    const [i, l, k, e] = ds
    const rows = []
    for (let jj = 0; jj < 6; jj++) if (!l || l === jj + 1)
      for (let a = 0; a < 4; a++) if (!i || i === a + 1)
        for (let b = 0; b < P; b++) if (!k || k === b + 1) rows.push((jj * 4 + a) * P + b)
    const T = M.map(r => sc(r, H / h))
    const baseMask = tabL[e] & tabK[k] & tabIJ[l * 5 + i]
    mats.push({ id: mats.length, T, ds, mass, rows, mask: e ? 1 << (e - 1) : full, baseMask })
  }
  grow(0, I, 1, [], 1)
  mats.sort((a, b) => b.mass - a.mass)
  mats.forEach((m, i) => { m.id = i })

  const scale11 = inv(H % 11, 11)
  const offsets = Array.from({ length: 24 }, (_, i) => P * i)

  // Track which base cells are actually used across ALL 72 faces
  const usedBaseMap = new Map() // orig mat.id -> compact baseIdx
  const usedBases = []
  function getBaseIdx(m) {
    let bi = usedBaseMap.get(m.id)
    if (bi === undefined) {
      bi = usedBases.length
      usedBaseMap.set(m.id, bi)
      usedBases.push(m)
    }
    return bi
  }

  let totalRaw = 0, totalPruned = 0
  const repData = []

  for (const [ix, x] of reps.entries()) {
    const opt = []
    for (const a of mats) {
      const r = mod(sc(mul(a.T, x), scale11), 11)
      for (const B of orient(r)) {
        const s = signCodeMap.get(JSON.stringify(B))
        assert(s !== undefined)
        const T = mm(B, a.T), R = mm(L, T)
        opt.push({ base: a, s, R, rows: a.rows, mask: a.mask })
      }
    }
    const coeff = new Int32Array(16 * opt.length)
    // Common exception buckets across all 6 faces of rep ix: buckets[a-1][b-1] = Set of raw pos
    const buckets = Array.from({ length: P - 1 }, () => Array.from({ length: Q - 1 }, () => new Set()))
    const faceTrees = []

    for (const face of FACES) {
      const { axis, sign } = face
      const i = (axis + 1) % 3, j = (axis + 2) % 3
      if (sign === 1) for (let t = 0; t < opt.length; t++) {
        const R = opt[t].R
        for (let h = 0; h < 4; h++) {
          const k = t * 16 + 4 * h, v = R[h]
          for (let uu = 0; uu < 3; uu++) coeff[k + uu] = v[uu]
          coeff[k + 3] = Math.abs(v[i]) + Math.abs(v[j])
        }
      }
      function step(y, g, prev) {
        const r = prev.slice(), sel = []
        const rhs = 16 * H * H * (4 ** g + (Math.abs(y[i]) + 1) ** 2 + (Math.abs(y[j]) + 1) ** 2)
        let threshold = Math.floor(Math.sqrt(rhs / 64))
        while (64 * threshold ** 2 < rhs) threshold++
        while (threshold > 0 && 64 * (threshold - 1) ** 2 >= rhs) threshold--
        const X = y[0], Y = y[1], Z = y[2], c = coeff
        for (let n = 0; n < c.length; n += 16) {
          if (c[n+12]*X + c[n+13]*Y + c[n+14]*Z - c[n+15] < threshold) continue
          if (c[n+8]*X + c[n+9]*Y + c[n+10]*Z < c[n+11]) continue
          if (c[n]*X + c[n+1]*Y + c[n+2]*Z < c[n+3] && c[n+4]*X + c[n+5]*Y + c[n+6]*Z < c[n+7]) continue
          const a = opt[n >>> 4], rows = a.rows, mask = a.mask
          let useful = false
          for (let t = 0; t < rows.length; t++) {
            const b = rows[t]
            if (r[b] & mask) { r[b] &= ~mask; useful = true }
          }
          if (useful) sel.push(a)
        }
        totalRaw += sel.length
        const kept = pruneSel(sel, prev, r)
        totalPruned += kept.length
        const codes = kept.map(a => (getBaseIdx(a.base) << 4) | a.s)
        // Verify pruned codes produce exact same r!
        const checkR = prev.slice()
        for (const a of kept) for (let t = 0; t < a.rows.length; t++) checkR[a.rows[t]] &= ~a.mask
        for (let k = 0; k < r.length; k++) assert.equal(checkR[k], r[k])

        let split = false
        outer: for (const off of offsets) for (let a = 1; a < P; a++) {
          const uu = r[off + a]
          if (!(uu & (uu - 1))) continue
          for (let b = 0; b < a; b++) {
            let both = uu & r[off + b]
            if (!(both & (both - 1))) continue
            if (g < 3) { split = true; break outer }
            const tVal = off / P
            for (; both; both &= both - 1) {
              const l = lsb(both)
              for (let t = both & (both - 1); t; t &= t - 1) {
                const l2 = lsb(t)
                const rawPos = 24 * P * l + (24 * b + tVal)
                buckets[a - b - 1][l2 - l - 1].add(rawPos)
              }
            }
          }
        }
        const children = split
          ? [[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]].map(v =>
              step(y.map((uu, k) => 2 * uu + (axis === k ? 0 : v[k])), g + 1, r))
          : []
        return { y, g, codes, kept, prev, r, children }
      }
      const root = step(face.b.slice(), 0, new Uint32Array(24 * P).fill(full))
      faceTrees.push({ face, root })
    }
    const exTable = buckets.map(row => row.map(s => [...s].sort((a, b) => a - b)))
    repData.push({ ix, x, exTable, faceTrees })
  }

  let depth = 1
  while ((1 << depth) < usedBases.length) depth++
  if (depth < 4) depth = 4
  const poolSize = 1 << depth
  console.log(`Family ${fam} (${p},${q}): usedBases=${usedBases.length} (depth=${depth}), rawCells=${totalRaw}, prunedCells=${totalPruned} (${(100*totalPruned/totalRaw).toFixed(1)}%)`)

  const ns = `Sun273568.Quad.Geo${fam}`
  const manifest = { fam, p, q, depth, usedBases: usedBases.length, totalRaw, totalPruned, tableMod: '', poolChunks: [], poolMod: '', repTabs: [], faceMods: [], familyMod: '' }

  // 3. Emit MaskTable module (split checks by row to keep peak RAM < 2 GiB)
  const tableMod = `A273568QuadGeoTable${fam}`
  manifest.tableMod = tableMod
  const jProofs = Array.from({ length: 7 }, (_, j) =>
    `private theorem tabIJ_j${j} : (List.range 5).all (fun i => tabIJ.get 6 (${j} * 5 + i) == repeatBits 24 (lane 4 6 ${j} &&& repeatBits 4 (lane 1 4 i) 3) 10) = true := by decide +kernel`
  ).join('\n')
  writeIfChanged(`${tableMod}.lean`, `import A273568QuadFastGeo
import A273568Field${p}
import A273568Field${q}

namespace ${ns}
open Sun273568.Quad Sun273568.Field Panels Strips
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

def tabL : BTree Nat := ${buildNatBTree(5, tabL)}
def tabK : BTree Nat := ${buildNatBTree(5, tabK)}
def tabIJ : BTree Nat := ${buildNatBTree(6, tabIJ)}
def tabBar : BTree Nat := ${buildNatBTree(5, tabBar)}
def fullMask : Nat := ${hex(fullMaskBig)}

def maskTab : MaskTable := ⟨tabL, tabK, tabIJ, tabBar, fullMask⟩

private theorem tabL_ok : (List.range (${Q} + 1)).all (fun l => tabL.get 5 l == lane (24 * ${P}) ${Q} l) = true := by decide +kernel
private theorem tabK_ok : (List.range (${P} + 1)).all (fun k => tabK.get 5 k == repeatBits (24 * ${P}) (lane 24 ${P} k) 5) = true := by decide +kernel
private theorem tabBar_ok : (List.range (${P} - 1)).all (fun j => tabBar.get 5 (j + 1) == repeatBits (24 * ${P}) (low (24 * (${P} - (j + 1)))) 5) = true := by decide +kernel
private theorem fullMask_ok : (fullMask == low (24 * ${P} * ${Q})) = true := by decide +kernel
${jProofs}

private theorem tabIJ_ok : (List.range 7).all (fun j => (List.range 5).all (fun i => tabIJ.get 6 (j * 5 + i) == repeatBits 24 (lane 4 6 j &&& repeatBits 4 (lane 1 4 i) 3) 10)) = true := by
  rw [List.all_eq_true]
  intro j hj
  rw [List.mem_range] at hj
  have h7 : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 := by omega
  rcases h7 with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact tabIJ_j0
  · exact tabIJ_j1
  · exact tabIJ_j2
  · exact tabIJ_j3
  · exact tabIJ_j4
  · exact tabIJ_j5
  · exact tabIJ_j6

theorem maskTab_ok : validMaskTable ${P} ${Q} maskTab = true := by
  simp only [validMaskTable, maskTab, tabL_ok, tabK_ok, tabIJ_ok, tabBar_ok, fullMask_ok, Bool.and_self]

end ${ns}
`)

  // 4. Emit BasePool split into chunks of 256 entries (subDepth = 8) so peak RAM <= 2.5 GiB!
  const subDepth = 8
  const chunkBits = depth - subDepth
  const numChunks = 1 << chunkBits
  const formatBase = idx => {
    const m = usedBases[idx < usedBases.length ? idx : 0]
    const [i, j, k, l] = m.ds
    return `⟨${tupMat(m.T)},${i},${j},${k},${l}⟩`
  }
  for (let c = 0; c < numChunks; c++) {
    const chunkMod = `A273568QuadGeoPool${fam}p${c}`
    manifest.poolChunks.push(chunkMod)
    const basePrefix = c << subDepth
    const treeSrc = buildEntryBTree(subDepth, idx => formatBase(idx), basePrefix)
    writeIfChanged(`${chunkMod}.lean`, `import ${tableMod}

namespace ${ns}
open Sun273568.Quad Sun273568.Field
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

def pool${c} : BasePool :=
  ${treeSrc}

theorem pool${c}_ok : poolValid ${p} ${q} dirs${p} dirs${q} pool${c} = true := by
  decide +kernel

end ${ns}
`)
  }

  function joinPoolTree(lo, hi) {
    if (lo + 1 === hi) return `pool${lo}`
    const mid = (lo + hi) >> 1
    return `(.node ${joinPoolTree(lo, mid)} ${joinPoolTree(mid, hi)})`
  }

  const poolMod = `A273568QuadGeoPool${fam}`
  manifest.poolMod = poolMod
  const poolOks = Array.from({ length: numChunks }, (_, c) => `pool${c}_ok`).join(', ')
  writeIfChanged(`${poolMod}.lean`, `${manifest.poolChunks.map(m => `import ${m}`).join('\n')}

namespace ${ns}
open Sun273568.Quad Sun273568.Field

def pool : BasePool :=
  ${joinPoolTree(0, numChunks)}

theorem pool_ok : poolValid ${p} ${q} dirs${p} dirs${q} pool = true := by
  simp only [pool, poolValid, ${poolOks}, Bool.and_self]

end ${ns}
`)

  // 5. Emit per-rep exception tables + precomputed flagTab (60x faster fastSparse!) and 6 face files
  for (const { ix, x, exTable, faceTrees } of repData) {
    const rTag = String(ix).padStart(2, '0')
    const tabMod = `A273568QuadGeo${fam}R${rTag}Tab`
    manifest.repTabs.push(tabMod)
    const exSrc = '[' + exTable.map(row => '[' + row.map(b => '[' + b.join(',') + ']').join(',') + ']').join(',\n') + ']'
    const flagArr = Array(1024).fill(0n)
    for (let a0 = 0; a0 < P - 1; a0++) {
      for (let b0 = 0; b0 < Q - 1; b0++) {
        let m = 0n
        for (const pos of exTable[a0][b0]) m |= 1n << BigInt(pos)
        flagArr[a0 * 32 + b0] = m
      }
    }
    const aCases = Array.from({ length: P - 1 }, (_, a0) => `a0 = ${a0}`).join(' ∨ ')
    const aRcases = Array.from({ length: P - 1 }, () => 'rfl').join('|')
    const aThms = Array.from({ length: P - 1 }, (_, a0) =>
      `private theorem ft_a${a0} : (List.range (${Q} - 1)).all (fun b0 => flagTab.get 10 (${a0} * 32 + b0) == flags (bucket union (${a0} + 1) (b0 + 1))) = true := by decide +kernel`
    ).join('\n')
    const aUses = Array.from({ length: P - 1 }, (_, a0) => `  · exact ft_a${a0}`).join('\n')
    writeIfChanged(`${tabMod}.lean`, `import A273568QuadFastGeo

namespace ${ns}.R${rTag}
open Sun273568.Quad
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

def union : Exceptions :=
${exSrc}

def flagTab : BTree Nat :=
  ${buildNatBTree(10, flagArr)}

${aThms}

theorem flagTab_ok : validFlagTab ${P} ${Q} union flagTab = true := by
  unfold validFlagTab
  rw [List.all_eq_true]
  intro a0 ha0
  rw [List.mem_range] at ha0
  have hP : ${aCases} := by omega
  rcases hP with ${aRcases}
${aUses}

end ${ns}.R${rTag}
`)

    for (const { face, root } of faceTrees) {
      const fMod = `A273568QuadGeo${fam}R${rTag}${face.name}`
      manifest.faceMods.push(fMod)
      const nodes = []
      const joins = []
      let defsSrc = ''
      let thmsSrc = ''
      const xTup = tupVec(x), rTup = tupVec(face.r)

      function emitNode(n, prevName) {
        const id = nodes.length
        const postName = `m${id}`
        const postBig = rowsToMaskBig(n.r, P, Q)
        nodes.push(n)
        defsSrc += `private def ${postName} : Nat := ${hex(postBig)}\n`
        const yTup = tupVec(n.y)
        const CHUNK = 450
        let codesExpr = ''
        if (n.codes.length > CHUNK) {
          const rCur = n.prev.slice()
          let before = prevName
          const tags = []
          for (let start = 0; start < n.codes.length; start += CHUNK) {
            const end = Math.min(start + CHUNK, n.codes.length)
            const keyTag = `${id}c${start}`
            tags.push(keyTag)
            for (const a of n.kept.slice(start, end)) {
              for (let t = 0; t < a.rows.length; t++) rCur[a.rows[t]] &= ~a.mask
            }
            const after = end === n.codes.length ? postName : `m${keyTag}`
            if (after !== postName) {
              defsSrc += `private def ${after} : Nat := ${hex(rowsToMaskBig(rCur, P, Q))}\n`
            }
            thmsSrc += `private def c${keyTag} : List Nat := [${n.codes.slice(start, end).join(',')}]\n`
            thmsSrc += `private theorem eq${keyTag} : ${before} ||| fastAccum ${H} maskTab ${depth} pool ${xTup} ${yTup} ${rTup} c${keyTag} = ${after} := by decide +kernel\n`
            before = after
          }
          codesExpr = tags.map(k => `c${k}`).reduce((a, b) => `(${a} ++ ${b})`)
          const pf = tags.map(k => `eq${k}`).reduce((a, b) => `(fastChain ${a} ${b})`)
          thmsSrc += `private theorem eq${id} : ${prevName} ||| fastAccum ${H} maskTab ${depth} pool ${xTup} ${yTup} ${rTup} ${codesExpr} = ${postName} := ${pf}\n`
        } else {
          codesExpr = `c${id}`
          thmsSrc += `private def c${id} : List Nat := [${n.codes.join(',')}]\n`
          thmsSrc += `private theorem eq${id} : ${prevName} ||| fastAccum ${H} maskTab ${depth} pool ${xTup} ${yTup} ${rTup} c${id} = ${postName} := by decide +kernel\n`
        }
        const isLeaf = n.children.length === 0
        if (isLeaf) {
          thmsSrc += `private theorem sp${id} : fastSparse ${P} ${Q} ${postName} maskTab R${rTag}.flagTab = true := by decide +kernel\n`
          joins.push(`private theorem done${id} : Certified ${p} ${q} dirs${p} dirs${q} ${xTup} ${yTup} ${rTup} R${rTag}.union ${prevName} :=\n  fastTerminal (H := ${H}) (P := ${P}) (Q := ${Q}) rfl rfl rfl maskTab_ok pool_ok R${rTag}.flagTab_ok eq${id} sp${id}\n`)
        } else {
          const cProofs = n.children.map(ch => emitNode(ch, postName))
          joins.push(`private theorem done${id} : Certified ${p} ${q} dirs${p} dirs${q} ${xTup} ${yTup} ${rTup} R${rTag}.union ${prevName} :=\n  fastBranch (H := ${H}) (P := ${P}) (Q := ${Q}) rfl rfl rfl maskTab_ok pool_ok eq${id} ${cProofs.join(' ')}\n`)
        }
        return `done${id}`
      }

      const rootProof = emitNode(root, '0')
      fs.writeFileSync(`${fMod}.lean`, `import ${poolMod}
import ${tabMod}

namespace ${ns}.R${rTag}.${face.name}
open Sun273568.Quad Sun273568.Field ${ns}
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

${defsSrc}
${thmsSrc}
${joins.join('')}
theorem complete : Certified ${p} ${q} dirs${p} dirs${q} ${xTup} ${tupVec(face.b)} ${rTup} R${rTag}.union 0 :=
  ${rootProof}

end ${ns}.R${rTag}.${face.name}
`)
    }
  }

  // 6. Emit A273568QuadFacesFamily<fam>.lean
  const familyMod = `A273568QuadFacesFamily${fam}`
  manifest.familyMod = familyMod
  const famImports = [
    `import A273568QuadPrune`,
    `import A273568Field${p}`,
    `import A273568Field${q}`,
    ...manifest.faceMods.map(m => `import ${m}`)
  ].join('\n')

  const exCases = reps.map((x, ix) => {
    const rTag = String(ix).padStart(2, '0')
    return `  if x = ${tupVec(x)} then ${ns}.R${rTag}.union else`
  }).join('\n')

  const sixProofs = reps.map((x, ix) => {
    const rTag = String(ix).padStart(2, '0')
    return `  · simp [exception${fam}]; exact ⟨${ns}.R${rTag}.PosX.complete, ${ns}.R${rTag}.NegX.complete, ${ns}.R${rTag}.PosY.complete, ${ns}.R${rTag}.NegY.complete, ${ns}.R${rTag}.PosZ.complete, ${ns}.R${rTag}.NegZ.complete⟩`
  }).join('\n')

  fs.writeFileSync(`${familyMod}.lean`, `${famImports}

namespace Sun273568.Quad
open Geo Mark OddGrid Sun273568.Field

def exception${fam} (x : Vec) : Exceptions :=
${exCases}
  []

theorem faces${fam} (x : Vec) (hx : x ∈ book0.reps) : Six ${p} ${q} dirs${p} dirs${q} x (exception${fam} x) := by
  change x ∈ [(0,1,3),(0,4,4),(1,0,3),(1,2,4),(2,1,4),(2,5,5),(3,0,1),(3,3,5),(4,0,4),(4,1,2),(5,2,5),(5,3,3)] at hx
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  unfold Six
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
${sixProofs}

#print axioms faces${fam}
end Sun273568.Quad
`)

  fs.writeFileSync(`quad-geo-manifest-${fam}.json`, JSON.stringify(manifest, null, 2))
  console.log(`Wrote ${familyMod}.lean and manifest (${manifest.faceMods.length} faces)`)
}

const arg = process.argv[2]
if (!arg) {
  console.error('Usage: node generate-quad-geo.js <fam|all>')
  process.exit(1)
}
const fams = arg === 'all' ? [1, 2, 3, 5, 6, 8] : [Number(arg)]
for (const f of fams) generateFamily(f)
