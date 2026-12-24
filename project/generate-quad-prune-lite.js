'use strict'
// Generates compact Lean 4 pruning certificates for any four-prime family (1, 2, 3, 5, 6, 8)
// targeting A273568QuadFastPrune.lean.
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

function pairIdx(a, b) {
  assert(a < b)
  return (b * (b - 1)) / 2 + a
}

function buildBTree(depth, fn, prefix = 0) {
  if (depth === 0) return `.leaf (${fn(prefix)})`
  const bit = 1 << (depth - 1)
  const l = buildBTree(depth - 1, fn, prefix)
  const r = buildBTree(depth - 1, fn, prefix | bit)
  return `.node (${l}) (${r})`
}

function buildNatBTree(depth, arr, prefix = 0) {
  if (depth === 0) return `(.leaf ${arr[prefix] !== undefined ? '0x' + arr[prefix].toString(16) : '0'})`
  const bit = 1 << (depth - 1)
  const l = buildNatBTree(depth - 1, arr, prefix)
  const r = buildNatBTree(depth - 1, arr, prefix | bit)
  // Compress identical zero subtrees
  if (l === '(.leaf 0)' && r === '(.leaf 0)') return '(.leaf 0)'
  return `(.node ${l} ${r})`
}

function packImg(arr, bits) {
  let v = 0n
  for (let i = 0; i < arr.length; i++) v |= BigInt(arr[i]) << BigInt(bits * i)
  return '0x' + v.toString(16)
}

const writeIfChanged = (file, content) => {
  if (!fs.existsSync(file) || fs.readFileSync(file, 'utf8') !== content) {
    fs.writeFileSync(file, content)
  }
}
const tupVec = v => `(${v[0]},${v[1]},${v[2]})`
const tupMat = M => `(${tupVec(M[0])},${tupVec(M[1])},${tupVec(M[2])})`

function generate(famId) {
  const [fam, p, q] = CASES[famId]
  assert(fam !== undefined, `Unknown family ${famId}`)
  const P = p + 1, Q = q + 1, pr = [3, 5, p, q], H = 15 * p * q
  const A = pr.map(rotations)
  const full = (1 << Q) - 1
  const idx = A.map(G => new Map(G.keys.map((s, i) => [s, i])))
  const Qpairs = (Q * (Q - 1)) / 2

  // 1. Build geometric initial set S (exact match with verify-quads.js)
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
    mats.push({ T, ds, mass, rows, mask: e ? 1 << (e - 1) : full })
  }
  grow(0, I, 1, [], 1)
  mats.sort((a, b) => b.mass - a.mass)

  const S = new Set(), scale11 = inv(H % 11, 11), stride = 24 * P * P * Q * Q
  const offsets = Array.from({ length: 24 }, (_, i) => P * i)
  for (const [ix, x] of reps.entries()) {
    const opt = []
    for (const a of mats) {
      const r = mod(sc(mul(a.T, x), scale11), 11)
      for (const B of orient(r)) {
        const T = mm(B, a.T), R = mm(L, T)
        opt.push({ R, rows: a.rows, mask: a.mask })
      }
    }
    const coeff = new Int32Array(16 * opt.length)
    for (let axis = 0; axis < 3; axis++) for (const sign of [1, -1]) {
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
        const r = prev.slice()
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
          for (let t = 0; t < rows.length; t++) r[rows[t]] &= ~mask
        }
        let split = false
        outer: for (const off of offsets) for (let a = 1; a < P; a++) {
          const uu = r[off + a]
          if (!(uu & (uu - 1))) continue
          for (let b = 0; b < a; b++) {
            let both = uu & r[off + b]
            if (!(both & (both - 1))) continue
            if (g < 3) { split = true; break outer }
            const base = ix * stride + off / P + 24 * (a + P * b)
            for (; both; both &= both - 1) {
              const l = lsb(both)
              for (let t = both & (both - 1); t; t &= t - 1)
                S.add(base + 24 * P * P * (lsb(t) + Q * l))
            }
          }
        }
        if (split) {
          for (const v of [[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]])
            step(y.map((uu, k) => 2 * uu + (axis === k ? 0 : v[k])), g + 1, r)
        }
      }
      step(sc(I[axis], sign), 0, new Uint32Array(24 * P).fill(full))
    }
  }
  console.log(`Family ${fam} (${p},${q}): initial S = ${S.size}`)

  // 2. Build Moves table and witnesses c
  const targets = new Map()
  for (const [i, v] of reps.entries()) for (const B of signed)
    targets.set(mod(mul(tr(B), v), 11).join(), [i, B])

  const moves = reps.map(x => pr.map((f, k) => A[k].R.map(U => {
    const [j, B] = targets.get(mod(sc(mul(U, x), inv(f, 11)), 11).join())
    const M = mm(B, U)
    const trM = tr(M)
    const colIdx = trM.findIndex(r => r.some(n => ((n % f) + f) % f !== 0))
    assert(colIdx >= 0)
    const col = trM[colIdx]
    const b = idx[k].get(key(col, f))
    assert(b !== undefined)
    const bVec = A[k].dirs[b]
    const nzIdx = bVec.findIndex(v => v % f !== 0)
    const factor = inv(col[nzIdx], f)
    const cVec = [0, 0, 0]
    cVec[colIdx] = factor
    assert.deepEqual(mod(mul(M, cVec), f), mod(bVec, f))
    const img = pr.map((s, l) => l === k ? null : A[l].dirs.map(d => idx[l].get(key(mul(M, d), s))))
    return { j, M, b, cVec, img }
  })))

  // Emit A273568QuadMoves<fam>.lean
  const dummyMove = '⟨0,0,(0,0,0),((0,0,0),(0,0,0),(0,0,0)),0,0,0,0⟩'
  const moveLookup = code => {
    const ix = code >> 7
    const k = (code >> 5) & 3
    const l = code & 31
    if (ix >= 12 || l >= A[k].dirs.length) return dummyMove
    const m = moves[ix][k][l]
    const i0 = k === 0 ? '0' : packImg(m.img[0], 2)
    const i1 = k === 1 ? '0' : packImg(m.img[1], 3)
    const i2 = k === 2 ? '0' : packImg(m.img[2], 5)
    const i3 = k === 3 ? '0' : packImg(m.img[3], 5)
    return `⟨${m.j},${m.b},${tupVec(m.cVec)},${tupMat(m.M)},${i0},${i1},${i2},${i3}⟩`
  }
  const movesTreeSrc = buildBTree(11, moveLookup)
  const movesFile = `A273568QuadMoves${fam}.lean`
  let repMoveThms = ''
  for (let ix = 0; ix < 12; ix++) {
    repMoveThms += `private theorem moves_x${ix} : (List.range 4).all (fun k => (List.range (dirsOf dirs${p} dirs${q} k).length).all (fun l => validMove ${p} ${q} dirs${p} dirs${q} ${ix} k l (moves.get 11 (${ix} * 128 + k * 32 + l)))) = true := by decide +kernel\n`
  }
  writeIfChanged(movesFile, `import A273568QuadPruneLiteDefs
import A273568Field${p}
import A273568Field${q}

namespace Sun273568.Quad.Prune${fam}
open Sun273568.Quad Sun273568.Quad.Lite Sun273568.Field
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

def moves : MoveTable :=
  ${movesTreeSrc}

${repMoveThms}
theorem moves_ok : validMoveTable ${p} ${q} dirs${p} dirs${q} moves = true := by
  unfold validMoveTable
  rw [List.all_eq_true]
  intro ix hix
  rw [List.mem_range] at hix
  have h12 : ix = 0 ∨ ix = 1 ∨ ix = 2 ∨ ix = 3 ∨ ix = 4 ∨ ix = 5 ∨ ix = 6 ∨ ix = 7 ∨ ix = 8 ∨ ix = 9 ∨ ix = 10 ∨ ix = 11 := by omega
  rcases h12 with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact moves_x0
  · exact moves_x1
  · exact moves_x2
  · exact moves_x3
  · exact moves_x4
  · exact moves_x5
  · exact moves_x6
  · exact moves_x7
  · exact moves_x8
  · exact moves_x9
  · exact moves_x10
  · exact moves_x11

#print axioms moves_ok
end Sun273568.Quad.Prune${fam}
`)
  console.log(`Wrote ${movesFile}`)

  // 3. Run pruning rounds and record exact layers and cuts
  const pair = (a, b, w) => a > b ? a + b * w : b + a * w
  const hStride = 24 * P * P
  const data = []
  for (const id of S) {
    const a = id % 4, b = (id / 4 | 0) % 6
    const c = (id / 24 | 0) % P, d = (id / (24 * P) | 0) % P
    const e = (id / hStride | 0) % Q, f = (id / (hStride * Q) | 0) % Q
    const ix = id / stride | 0
    assert(d < c && c < P && f < e && e < Q)
    const dst = []
    for (let k = 0; k < 4; k++) {
      for (const l of k === 0 ? [a] : k === 1 ? [b] : k === 2 ? [d, c] : [f, e]) {
        const { j, b: g, img } = moves[ix][k][l]
        dst.push(j * stride + (k === 0 ? g : img[0][a]) + 4 * (k === 1 ? g : img[1][b]) +
          24 * (k === 2 ? g : pair(img[2][c], img[2][d], P)) +
          hStride * (k === 3 ? g : pair(img[3][e], img[3][f], Q)))
      }
    }
    const rec = {
      id, ix, t: 4 * b + a, d, c, f, e, dst,
      k1: id - 24 * P * d, k2: id - 24 * (c + P * d - d),
      l1: id - hStride * Q * f, l2: id - hStride * (e + Q * f - f)
    }
    data.push(rec)
  }

  function makeLayerMasks(liveArr) {
    const masks = Array(288).fill(0n)
    for (const s of liveArr) {
      const bp = BigInt(Qpairs * pairIdx(s.d, s.c) + pairIdx(s.f, s.e))
      masks[s.ix * 24 + s.t] |= 1n << bp
    }
    return masks
  }

  let live = data
  const curS = new Set(S)
  const layers = [makeLayerMasks(live)]
  const roundCuts = []

  for (;;) {
    const uProj = new Set(), vProj = new Set()
    for (const s of live) {
      uProj.add(s.k1); uProj.add(s.k2)
      vProj.add(s.l1); vProj.add(s.l2)
    }
    const next = []
    // Per rep (0..11), per t (0..23): list of packed cuts
    const cutsByRep = Array.from({ length: 12 }, () => Array.from({ length: 24 }, () => []))
    let cutCount = 0
    for (const s of live) {
      let kind = -1
      // Prefer single-target cuts (kind 0, 1) first because they only do 1 testBit!
      if (!curS.has(s.dst[0])) kind = 0
      else if (!curS.has(s.dst[1])) kind = 1
      else if (!uProj.has(s.dst[2])) kind = 2
      else if (!uProj.has(s.dst[3])) kind = 3
      else if (!vProj.has(s.dst[4])) kind = 4
      else if (!vProj.has(s.dst[5])) kind = 5
      if (kind >= 0) {
        const packed = s.d | (s.c << 5) | (s.f << 10) | (s.e << 15) | (kind << 20)
        cutsByRep[s.ix][s.t].push(packed)
        cutCount++
      } else {
        next.push(s)
      }
    }
    if (cutCount === 0) break
    roundCuts.push(cutsByRep)
    live = next
    curS.clear()
    for (const s of live) curS.add(s.id)
    layers.push(makeLayerMasks(live))
    console.log(`  Round ${roundCuts.length - 1}: cut ${cutCount}, remaining ${live.length}`)
  }

  // 4. Match final survivors to Walk<fam> arc keys
  const walkSrc = fs.readFileSync(`A273568Walk${fam}.lean`, 'utf8')
  const arcKeysByState = new Map()
  for (const m of walkSrc.matchAll(/⟨(\d+),(\d+),(m\d+x\d+)⟩/g)) {
    const keyNum = Number(m[1])
    const stateId = Math.floor(keyNum / P)
    if (!arcKeysByState.has(stateId)) arcKeysByState.set(stateId, keyNum)
  }
  const keptAll = Array.from({ length: 12 }, () => Array.from({ length: 24 }, () => []))
  for (const s of live) {
    const arcKey = arcKeysByState.get(s.id)
    assert(arcKey !== undefined, `Missing arc key for survivor ${s.id}`)
    const packed = s.d | (s.c << 5) | (s.f << 10) | (s.e << 15)
    keptAll[s.ix][s.t].push([packed, arcKey])
  }

  // 5. Emit A273568QuadLayers<fam>.lean
  const layersFile = `A273568QuadLayers${fam}.lean`
  let layersSrc = `import A273568QuadPruneLiteDefs\n\nnamespace Sun273568.Quad.Prune${fam}\nopen Sun273568.Quad Sun273568.Quad.Lite\nset_option maxRecDepth 64000\n\n`
  for (let r = 0; r < layers.length; r++) {
    layersSrc += `def L${r} : QuadLayer :=\n  ${buildNatBTree(9, layers[r])}\n\n`
  }
  layersSrc += `end Sun273568.Quad.Prune${fam}\n`
  writeIfChanged(layersFile, layersSrc)
  console.log(`Wrote ${layersFile} (${layers.length} layers)`)

  // 6. Emit per-round cut verification files (split heavy reps into 3 sub-modules of 8 t-values each so peak RAM stays <= 3.5 GiB!)
  const tCases = Array.from({ length: 24 }, (_, t) => `t = ${t}`).join(' ∨ ')
  const tRcases = Array.from({ length: 24 }, () => 'rfl').join('|')
  const cutModules = []
  for (let r = 0; r < roundCuts.length; r++) {
    const totalRound = roundCuts[r].reduce((acc, rep) => acc + rep.reduce((a, b) => a + b.length, 0), 0)
    if (totalRound > 3000) {
      for (let ix = 0; ix < 12; ix++) {
        const repCount = roundCuts[r][ix].reduce((a, b) => a + b.length, 0)
        const modName = `A273568QuadCut${fam}r${r}x${ix}`
        if (repCount > 5000) {
          const subTags = [['a', 0, 8], ['b', 8, 16], ['c', 16, 24]]
          for (const [tag, t0, t1] of subTags) {
            const subMod = `${modName}${tag}`
            cutModules.push({ modName: subMod, r, ix, single: false, isSub: true })
            let tDefs = '', tThms = ''
            for (let t = t0; t < t1; t++) {
              tDefs += `def cuts_r${r}_x${ix}_t${t} : List Nat := [${roundCuts[r][ix][t].join(',')}]\n`
              tThms += `theorem ok_r${r}_x${ix}_t${t} : validCell ${P} ${Q} moves L${r} L${r+1} ${ix} ${t} cuts_r${r}_x${ix}_t${t} = true := by decide +kernel\n`
            }
            writeIfChanged(`${subMod}.lean`, `import A273568QuadMoves${fam}
import A273568QuadLayers${fam}

namespace Sun273568.Quad.Prune${fam}
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

${tDefs}
${tThms}
end Sun273568.Quad.Prune${fam}
`)
          }
          cutModules.push({ modName, r, ix, single: true, isSub: false })
          const repList = '[' + Array.from({ length: 24 }, (_, t) => `cuts_r${r}_x${ix}_t${t}`).join(',') + ']'
          const tUses = Array.from({ length: 24 }, (_, t) => `  · exact ok_r${r}_x${ix}_t${t}\n`).join('')
          writeIfChanged(`${modName}.lean`, `import ${modName}a
import ${modName}b
import ${modName}c

namespace Sun273568.Quad.Prune${fam}
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxRecDepth 64000

private def cuts_r${r}_x${ix} : List (List Nat) := ${repList}

theorem cut_r${r}_x${ix} : validRepRound ${P} ${Q} moves L${r} L${r+1} ${ix} cuts_r${r}_x${ix} = true := by
  unfold validRepRound
  rw [List.all_eq_true]
  intro t ht
  rw [List.mem_range] at ht
  have h24 : ${tCases} := by omega
  rcases h24 with ${tRcases}
${tUses}
end Sun273568.Quad.Prune${fam}
`)
        } else {
          cutModules.push({ modName, r, ix, single: true, isSub: false })
          let tDefs = '', tThms = '', tUses = ''
          for (let t = 0; t < 24; t++) {
            tDefs += `private def cuts_t${t} : List Nat := [${roundCuts[r][ix][t].join(',')}]\n`
            tThms += `private theorem ok_t${t} : validCell ${P} ${Q} moves L${r} L${r+1} ${ix} ${t} cuts_t${t} = true := by decide +kernel\n`
            tUses += `  · exact ok_t${t}\n`
          }
          const repList = '[' + Array.from({ length: 24 }, (_, t) => `cuts_t${t}`).join(',') + ']'
          writeIfChanged(`${modName}.lean`, `import A273568QuadMoves${fam}
import A273568QuadLayers${fam}

namespace Sun273568.Quad.Prune${fam}
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

${tDefs}
${tThms}
private def cuts_r${r}_x${ix} : List (List Nat) := ${repList}

theorem cut_r${r}_x${ix} : validRepRound ${P} ${Q} moves L${r} L${r+1} ${ix} cuts_r${r}_x${ix} = true := by
  unfold validRepRound
  rw [List.all_eq_true]
  intro t ht
  rw [List.mem_range] at ht
  have h24 : ${tCases} := by omega
  rcases h24 with ${tRcases}
${tUses}
end Sun273568.Quad.Prune${fam}
`)
        }
      }
    } else {
      const modName = `A273568QuadCut${fam}r${r}`
      cutModules.push({ modName, r, ix: -1, single: false, isSub: false })
      let src = `import A273568QuadMoves${fam}
import A273568QuadLayers${fam}

namespace Sun273568.Quad.Prune${fam}
open Sun273568.Quad Sun273568.Quad.Lite
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

`
      for (let ix = 0; ix < 12; ix++) {
        const listSrc = '[' + roundCuts[r][ix].map(ts => '[' + ts.join(',') + ']').join(',') + ']'
        src += `private def cuts_r${r}_x${ix} : List (List Nat) := ${listSrc}\n`
        src += `theorem cut_r${r}_x${ix} : validRepRound ${P} ${Q} moves L${r} L${r+1} ${ix} cuts_r${r}_x${ix} = true := by decide +kernel\n\n`
      }
      src += `end Sun273568.Quad.Prune${fam}\n`
      writeIfChanged(`${modName}.lean`, src)
    }
  }
  console.log(`Wrote ${cutModules.length} cut modules across ${roundCuts.length} rounds`)

  // 7. Emit A273568QuadFinal<fam>.lean (connects faces<fam> + L0..LR + keptAll -> DataFor set<fam>)
  const lastR = layers.length - 1
  const keptSrc = '[' + keptAll.map(rep => '[' + rep.map(ts =>
    '[' + ts.map(([v, k]) => `(${v},${k})`).join(',') + ']'
  ).join(',') + ']').join(',\n  ') + ']'

  const imports = [
    `import A273568QuadFacesFamily${fam}`,
    `import A273568QuadTarget
import A273568QuadPruneLiteProof`,
    `import A273568QuadMoves${fam}`,
    `import A273568QuadLayers${fam}`,
    ...cutModules.filter(c => !c.isSub).map(c => `import ${c.modName}`)
  ].join('\n')

  let roundProofs = ''
  for (let r = 0; r < roundCuts.length; r++) {
    roundProofs += `
theorem round${r}_ok : RoundOk ${P} ${Q} moves L${r} L${r+1} := by
  intro ix hix
  have h12 : ix = 0 ∨ ix = 1 ∨ ix = 2 ∨ ix = 3 ∨ ix = 4 ∨ ix = 5 ∨ ix = 6 ∨ ix = 7 ∨ ix = 8 ∨ ix = 9 ∨ ix = 10 ∨ ix = 11 := by omega
  rcases h12 with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨_, cut_r${r}_x0⟩
  · exact ⟨_, cut_r${r}_x1⟩
  · exact ⟨_, cut_r${r}_x2⟩
  · exact ⟨_, cut_r${r}_x3⟩
  · exact ⟨_, cut_r${r}_x4⟩
  · exact ⟨_, cut_r${r}_x5⟩
  · exact ⟨_, cut_r${r}_x6⟩
  · exact ⟨_, cut_r${r}_x7⟩
  · exact ⟨_, cut_r${r}_x8⟩
  · exact ⟨_, cut_r${r}_x9⟩
  · exact ⟨_, cut_r${r}_x10⟩
  · exact ⟨_, cut_r${r}_x11⟩
`
  }

  let initProofs = ''
  for (let ix = 0; ix < 12; ix++) {
    initProofs += `theorem init_x${ix} : checkExceptionsRow ${P} ${Q} (exception${fam} (repAt ${ix})) L0 ${ix} = true := by decide +kernel\n`
  }

  let safeChain = `  have s0 : SafeQuad set${fam} ${p} ${q} dirs${p} dirs${q} L0 := initialSafe shape${fam} faces${fam} init_ok\n`
  for (let r = 0; r < roundCuts.length; r++) {
    safeChain += `  have s${r+1} : SafeQuad set${fam} ${p} ${q} dirs${p} dirs${q} L${r+1} := advanceQuad shape${fam} (by decide) (by decide) Field.ok${p} Field.ok${q} moves_ok s${r} round${r}_ok\n`
  }

  const finalFile = `A273568QuadDone${fam}.lean`
  fs.writeFileSync(finalFile, `${imports}

namespace Sun273568.Quad.Prune${fam}
open Sun273568.Quad Sun273568.Quad.Lite Sun273568.Mark Sun273568.Field
set_option maxHeartbeats 180000000
set_option maxRecDepth 64000

${initProofs}
theorem init_ok : checkInitial ${P} ${Q} exception${fam} L0 = true := by
  unfold checkInitial
  rw [List.all_eq_true]
  intro ix hix
  rw [List.mem_range] at hix
  have h12 : ix = 0 ∨ ix = 1 ∨ ix = 2 ∨ ix = 3 ∨ ix = 4 ∨ ix = 5 ∨ ix = 6 ∨ ix = 7 ∨ ix = 8 ∨ ix = 9 ∨ ix = 10 ∨ ix = 11 := by omega
  rcases h12 with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact init_x0
  · exact init_x1
  · exact init_x2
  · exact init_x3
  · exact init_x4
  · exact init_x5
  · exact init_x6
  · exact init_x7
  · exact init_x8
  · exact init_x9
  · exact init_x10
  · exact init_x11
${roundProofs}
private def keptAll : List (List (List (Nat × Nat))) :=
  ${keptSrc}

theorem final_ok : checkFinal set${fam} ${q} dirs${p} dirs${q} L${lastR} keptAll = true := by
  decide +kernel

theorem data_done : DataFor set${fam} ${p} ${q} dirs${p} dirs${q} := by
${safeChain}  exact dataForOfFinal shape${fam} faces${fam} s${lastR} final_ok

#print axioms data_done
#check data_done
end Sun273568.Quad.Prune${fam}
`)
  console.log(`Wrote ${finalFile}`)
  fs.writeFileSync(`quad-prune-manifest-${fam}.json`, JSON.stringify({
    fam, p, q, rounds: roundCuts.length,
    movesFile, layersFile,
    cutModules: cutModules.map(c => `${c.modName}.lean`),
    finalFile
  }, null, 2))
}

const arg = process.argv[2]
if (!arg) {
  console.error('Usage: node generate-quad-prune.js <fam|all>')
  process.exit(1)
}
const fams = arg === 'all' ? [1, 2, 3, 5, 6, 8] : [Number(arg)]
for (const f of fams) generate(f)
