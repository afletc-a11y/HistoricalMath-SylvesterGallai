// Test the necessary incidences for an octagonal hull at n=18, 19, or 21 (with specified boundary occupancy).
// Hull vertices are indexed 0..7. Bits 0..27 represent their unordered pairs.
import assert from 'node:assert/strict';
import { spawnSync } from 'node:child_process';

const reverse = process.argv.includes('--reverse');
const boundaryArgument = process.argv.find(arg => arg.startsWith('--boundary='));
const boundary = boundaryArgument ? Number(boundaryArgument.split('=')[1]) : null;
if (boundary !== null) assert(Number.isInteger(boundary) && boundary >= 0 && boundary <= 3);
const n = boundary !== null ? 21 : process.argv.includes('--nineteen') ? 19 : 18;
const witnessCount = n - 8;
const coreCount = witnessCount - (boundary ?? 0);
const nativeControl=process.argv.includes('--chord-control');
const first = process.argv.includes('--first');
const row = () => Array(8).fill(0);
const pair = Array.from({length: 8}, row);
let pairCount = 0;
for (let i = 0; i < 8; i++) {
  for (let j = i + 1; j < 8; j++) pair[i][j] = pair[j][i] = 1 << pairCount++;
}
const allChords = (1 << pairCount) - 1;
const chord = (i, j) => pair[i % 8][j % 8];
const union = items => items.reduce((a, b) => a | b, 0);
const indices = Array.from({length: 8}, (_, i) => i);
const star = pair.map(union);
const short = union(indices.map(i => chord(i, i + 2)));
function count(mask) {
  let total = 0;
  for (; mask; mask &= mask - 1) total++;
  return total;
}

const finite = [];
for (let subset = 0; subset < 256; subset++) {
  const vertices = indices.filter(i => subset & (1 << i));
  if (vertices.length % 2) continue;
  const half = vertices.length / 2;
  finite.push(union(vertices.slice(0, half).map((v, j) => chord(v, vertices[j + half]))));
}
assert.equal(new Set(finite).size, 128);
assert.equal(finite.filter(m => count(m) === 4).length, 1);
assert.equal(count(short), 8);
if (reverse) finite.reverse();

const directions = indices.slice(0, 4).map(i => {
  const supports = chord(i, i + 1) | chord(i + 4, i + 5);
  const chainA = [i + 2, i + 3], chainB = [i + 7, i + 6];
  const onePair = chainA.flatMap(a => chainB.map(b => chord(a, b)));
  const twoPairs = chord(chainA[0], chainB[0]) | chord(chainA[1], chainB[1]);
  const result = [0, twoPairs, ...onePair].map(mask => mask | supports);
  assert(result.every(mask => !(mask & short)));
  return reverse ? result.reverse() : result;
});


// A dihedral relabeling preserves incidence and the number of boundary marks.
// The four distinguished directions follow their pairs of opposite support edges.
function symmetries() {
  const transforms = [];
  for (let offset=0; offset<8; offset++) for (const sign of [-1,1]) {
    const vertex = i => (offset + sign*i + 8) % 8;
    const image = new Map();
    for (const mask of new Set([...finite,...directions.flat()])) {
      let result = 0;
      for (let i=0; i<8; i++) for (let j=i+1; j<8; j++) {
        if (mask & chord(i,j)) result |= chord(vertex(i),vertex(j));
      }
      image.set(mask,result);
    }
    const index = [0,1,2,3].map(i => (offset + sign*i + (sign<0 ? -1 : 0) + 8) % 4);
    transforms.push({image,index});
  }
  return transforms;
}
const transforms = symmetries();
function canonicalDirections(masks) {
  for (const {image,index} of transforms) {
    const candidate = Array(4);
    masks.forEach((m,i) => { candidate[index[i]]=image.get(m); });
    for (let i=0; i<4; i++) {
      if (candidate[i] < masks[i]) return false;
      if (candidate[i] > masks[i]) break;
    }
  }
  return true;
}

const stats = {cores:0, separate:0, directions: 0, nodes: 0, covered: 0, compatible: 0, pairPartitions: 0, ordered: 0};
// Once all determined lines are specified, the lines through each direction
// are the levels of a real linear functional on the finite points.
// Vertices have ids 0..7; witness z has id 8+z (8..11 are directions).
function orderedProjections(witnesses, lines) {
  for (let dir=0; dir<4; dir++) {
    const levels = lines.filter(line => line.includes(8+dir));
    const levelOf = Array(8+witnessCount).fill(-1);
    for (const [i,line] of levels.entries()) {
      for (const point of line) if (point !== 8+dir) {
        assert.equal(levelOf[point], -1);
        levelOf[point] = i;
      }
    }
    for (let i=0; i<levelOf.length; i++) if (i<8 || i>=12) assert(levelOf[i]>=0);
    const lower = levelOf[dir], upper = levelOf[(dir+4)%8];
    const middle = levels.map((_,i)=>i).filter(i=>i!==lower && i!==upper);
    const rank = Array(levels.length).fill(-1);
    rank[lower] = 0;
    rank[upper] = levels.length-1;
    const at = v => rank[levelOf[v]];
    function valid() {
      for (const chain of [[2,3],[7,6]]) {
        const a = at((dir+chain[0])%8), b = at((dir+chain[1])%8);
        if (!(0<a && a<b && b<levels.length-1)) return false;
      }
      for (let z=4; z<witnessCount; z++) {
        const v = at(8+z);
        for (let i=0; i<8; i++) for (let j=i+1;j<8;j++) if (witnesses[z] & chord(i,j)) {
          const a=at(i), b=at(j);
          if (a===b ? v!==a : !(Math.min(a,b)<v && v<Math.max(a,b))) return false;
        }
      }
      return true;
    }
    function order(next) {
      if (next===levels.length-1) return valid();
      for (const i of middle) if (rank[i]<0) {
        rank[i]=next;
        if (order(next+1)) return true;
        rank[i]=-1;
      }
      return false;
    }
    if (!order(1)) return false;
  }
  return true;
}
const edgeBits = indices.map(i => chord(i, i+1));
const edges = union(edgeBits);
const patterns = new Map();
function hullLevels(dir, mask) {
  const key = dir + ':' + mask;
  if (patterns.has(key)) return patterns.get(key);
  const result = [];
  for (let size=6;size<=8;size++) {
    for (let a=1;a<size-1;a++) for(let b=a+1;b<size-1;b++)
    for (let c=1;c<size-1;c++) for(let d=c+1;d<size-1;d++) {
      const rank=Array(8);
      [0,0,a,b,size-1,size-1,d,c].forEach((v,i)=>rank[(i+dir)%8]=v);
      let actual=0;
      const population=Array(size).fill(0), pairAt=Array(size).fill(0);
      for(let i=0;i<8;i++) {
        population[rank[i]]++;
        for(let j=0;j<i;j++) if(rank[i]===rank[j]) {
          actual |= chord(i,j);
          pairAt[rank[i]]=chord(i,j);
        }
      }
      if(actual===mask) result.push({rank,population,pairAt});
    }
  }
  patterns.set(key,result);
  return result;
}
function optionsFor(mask, pattern) {
  const {rank,population,pairAt}=pattern;
  const size=population.length;
  let lo=0, hi=size-1;
  for (let i=0; i<8; i++) for (let j=i+1; j<8; j++) if (mask & chord(i,j)) {
    const a=rank[i], b=rank[j];
    lo=Math.max(lo,Math.min(a,b)+Number(a!==b));
    hi=Math.min(hi,Math.max(a,b)-Number(a!==b));
  }
  let choices=0;
  for(let r=lo;r<=hi;r++) if(!pairAt[r] || (mask & pairAt[r])) choices |= 1<<r;
  return choices;
}
const optionCache = new WeakMap();
function choicesFor(mask, pattern) {
  if(!optionCache.has(pattern))optionCache.set(pattern,new Map());
  const map=optionCache.get(pattern);
  if(!map.has(mask))map.set(mask,optionsFor(mask,pattern));
  return map.get(mask);
}
function feasible(marks,dir) {
  for(const pattern of hullLevels(dir,marks[dir])) {
    const candidates=marks.slice(4).map(m=>choicesFor(m,pattern));
    if(candidates.some(v=>v===0))continue;
    candidates.sort((a,b)=>count(a)-count(b));
    const pop=pattern.population.slice();
    function place(i) {
      if(i===candidates.length)return pop.every(v=>v>=2 && v<=3);
      for(let rest=candidates[i];rest;rest&=rest-1) {
        const p=31-Math.clz32(rest&-rest);
        if(pop[p]>=3)continue;
        pop[p]++;
        if(place(i+1))return true;
        pop[p]--;
      }
      return false;
    }
    if(place(0))return true;
  }
  return false;
}

// At v the rays to the seven other vertices occur in strictly cyclic order.
// If a finite point lies on an open chord, its ray lies between the endpoint
// rays. Any group on one residual line must have a common sector at v.
const sectorCache = indices.map(() => new Map());
function sectors(vertex, mask) {
  if (sectorCache[vertex].has(mask)) return sectorCache[vertex].get(mask);
  let lo = 1, hi = 7;
  for (let a = 1; a < 7; a++) for (let b = a+1; b <= 7; b++) {
    if (mask & chord(vertex+a, vertex+b)) {
      lo = Math.max(lo, a);
      hi = Math.min(hi, b);
    }
  }
  let bits = 0;
  for (let a = lo; a < hi; a++) bits |= 1 << a;
  sectorCache[vertex].set(mask,bits);
  return bits;
}
const partitionCache = new Map();
function partitions(labels) {
  const key = labels.reduce((bits,i) => bits | (1<<i),0);
  if (partitionCache.has(key)) return partitionCache.get(key);
  if (!labels.length) return [[]];
  const [first, ...rest] = labels;
  const result = [];
  for (let i=0; i<rest.length; i++) {
    const left = rest.filter((_, j) => i !== j);
    for (const part of partitions(left)) result.push([[first, rest[i]], ...part]);
    for (let j=0; j<left.length; j++) {
      const others = left.filter((_, k) => k !== j);
      // The two partners of the first label occur in increasing order.
      if (rest[i] >= left[j]) continue;
      for (const part of partitions(others)) result.push([[first, rest[i], left[j]], ...part]);
    }
  }
  partitionCache.set(key,result);
  return result;
}
assert.deepEqual([0,1,2,3,4,5,6].map(n => partitions(indices.slice(0,n)).length), [1,0,1,1,3,10,25]);
function compatible(witnesses) {
  const available = Array.from({length: witnessCount}, (_, i) => ((1 << witnessCount) - 1) ^ (1 << i));
  const free = block => block.every((x,i) => block.slice(i+1).every(y => available[x] & (1 << y)));
  function toggle(block) {
    for (const x of block) for (const y of block) if (x !== y) available[x] ^= 1 << y;
  }
  toggle([0,1,2,3]);
  const split = [];
  const lines = []; // Base omitted: it contains only directions.
  for (const i of indices) {
    const residual = [];
    for (const [label, mask] of witnesses.entries()) if (!(mask & star[i])) residual.push(label);
    if (residual.length === 1 || residual.length > n - 15) return false;
    if (residual.length) {
      const options = partitions(residual).filter(part => part.every(block => {
        if (!free(block)) return false;
        if (n !== 21) return true;
        return block.reduce((bits,z) => z<4 ? bits : bits & sectors(i,witnesses[z]), 126) !== 0;
      }));
      if (!options.length) return false;
      split.push([i,options]);
    }
    for (let j = i+1; j < 8; j++) {
      const on = [];
      for (const [label, mask] of witnesses.entries()) if (mask & chord(i,j)) on.push(label);
      assert(on.length === 1 || on.length === 2);
      lines.push([i,j,...on.map(z=>8+z)]);
      if (on.length === 2) {
        if (!free(on)) return false;
        toggle(on);
      }
    }
  }
  for (const item of split) {
    item[1] = item[1].filter(part => part.every(free));
    if (!item[1].length) return false;
  }
  split.sort((a,b) => a[1].length - b[1].length);
  let abstractPassed = false;
  function partitionPairs() {
    const x = available.findIndex(row => row !== 0);
    if (x === -1) {
      abstractPassed = true;
      return orderedProjections(witnesses, lines);
    }
    const y = 31 - Math.clz32(available[x] & -available[x]);
    const common = available[x] & available[y];
    for (let z=0; z<witnessCount; z++) if (common & (1 << z)) {
      const blocks = [[x,y,z]];
      for (let w=z+1; w<witnessCount; w++) if (available[z] & common & (1 << w)) blocks.push([x,y,z,w]);
      for (const block of blocks) {
        toggle(block);
        lines.push(block.map(z=>8+z));
        if (partitionPairs()) return true;
        lines.pop();
        toggle(block);
      }
    }
    return false;
  }
  let localPassed = false;
  function placeSplit(i) {
    if (i === split.length) {
      localPassed = true;
      return partitionPairs();
    }
    const [vertex, options] = split[i];
    for (const groups of options) {
      if (!groups.every(free)) continue;
      for (const block of groups) {
        toggle(block);
        lines.push([vertex,...block.map(z=>8+z)]);
      }
      if (placeSplit(i+1)) return true;
      for (const block of groups) {
        lines.pop();
        toggle(block);
      }
    }
    return false;
  }
  const passed = placeSplit(0);
  if (localPassed) stats.compatible++;
  if (abstractPassed) stats.pairPartitions++;
  return passed;
}

// A realizable octagon exercises all four projection tests, including singleton
// levels, parallel chords and interior points on several chords.
function checkProjectionExample() {
  const points = [[2,0],[4,0],[6,2],[6,4],[4,6],[2,6],[0,4],[0,2],
    [2,2],[4,2],[4,4],[2,4],[3,3],[3,0],[3,6],[1,2],[5,4]].slice(0,4+witnessCount);
  const id = i => i<8 ? i : i+4;
  const masks = Array(witnessCount).fill(0), lines = [];
  for (let d=0;d<4;d++) {
    const dx=points[d+1][0]-points[d][0], dy=points[d+1][1]-points[d][1];
    const values=points.map(([x,y])=>dx*y-dy*x);
    for (const v of new Set(values)) lines.push([8+d,...values.flatMap((w,i)=>w===v?[id(i)]:[])]);
    for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)if(values[i]===values[j])masks[d]|=chord(i,j);
  }
  for(let z=8;z<points.length;z++)for(let i=0;i<8;i++)for(let j=i+1;j<8;j++) {
    const [a,b]=points[i], [x,y]=points[j], [u,v]=points[z];
    if ((x-a)*(v-b)===(y-b)*(u-a)) masks[z-4]|=chord(i,j);
  }
  assert(orderedProjections(masks,lines));
}
// Seventeen finite points with six horizontal levels of populations
// 3,3,3,3,3,2. Compute the masks from coordinates as a positive control
// for the independent level-occupancy routine.
function checkOccupancyExample() {
  const points = [[2,0],[4,0],[6,2],[6,4],[4,6],[2,6],[0,4],[0,2],
    [3,0],[2,1],[3,1],[4,1],[3,2],[1,3],[3,3],[5,3],[3,4]];
  const marks = Array(13).fill(0);
  for (let i=0; i<8; i++) for (let j=i+1; j<8; j++) {
    const [x,y] = points[i], [u,v] = points[j];
    if (y === v) marks[0] |= chord(i,j);
    for (let z=8; z<points.length; z++) {
      const [a,b] = points[z];
      if ((a-x)*(v-y) === (b-y)*(u-x)) marks[z-4] |= chord(i,j);
    }
  }
  assert(feasible(marks,0));
}
checkOccupancyExample();
checkProjectionExample();

const pivotBits = Array.from({length: 28}, (_, i) => 1 << i);
if (reverse) pivotBits.reverse();
// Each boundary nonvertex is in a distinct open edge. It cannot add a
// missing chord because every edge is already a marked-direction support.
function decorate(core) {
  stats.cores++;
  function check(marks, start, left) {
    if (left) {
      for (let i=start; i<=8-left; i++) check([...marks,edgeBits[i]],i+1,left-1);
      return;
    }
    stats.covered++;
    // At three boundary marks, measure the independent-level relaxation.
    // Other sizes go directly to the joint residual and projection checks.
    if (boundary === 3 && ![0,1,2,3].every(d=>feasible(marks,d))) return;
    if (boundary === 3) stats.separate++;
    if (compatible(marks)) {
      stats.ordered++;
      if (stats.ordered === 1) console.log('First surviving assignment', JSON.stringify(marks));
    }
  }
  check(core,0,boundary ?? 0);
}
function fill(witnesses, covered, twice, candidates) {
  stats.nodes++;
  const missing = allChords ^ covered;
  const slots = coreCount - witnesses.length;
  if (!slots) {
    if (!missing) decorate(witnesses);
    return;
  }
  if (count(missing & short) > 2 * slots) return;
  // Only one candidate pairs all eight vertices. Two copies would share four chords.
  const bonus = candidates.some(m => count(m) === 4) ? 1 : 0;
  if (count(missing) > 3 * slots + bonus) return;
  let pivot = 0, fewest = Infinity;
  for (const bit of pivotBits) {
    if (!(missing & bit)) continue;
    const possibilities = candidates.reduce((n, m) => n + Number(Boolean(m & bit)), 0);
    if (possibilities === 0) return;
    if (possibilities < fewest) {
      fewest = possibilities;
      pivot = bit;
    }
  }
  // In a completion, take the first remaining candidate covering the pivot.
  // Later branches may exclude earlier pivot candidates. The selected candidate
  // itself may recur if compatible, including a repeated empty or singleton mask.
  const earlier = new Set();
  for (const mask of candidates) {
    if (first && stats.ordered) return;
    if (pivot && !(mask & pivot)) continue;
    const nextTwice = twice | (mask & covered);
    const next = candidates.filter(q =>
      !earlier.has(q) && !(q & nextTwice) && count(q & mask) <= 1);
    fill([...witnesses, mask], covered | mask, nextTwice, next);
    earlier.add(mask);
  }
}

// For a residual direction, its line through the vertex exits the opposite
// boundary through an open edge whose endpoints straddle the vertex level.
function raySectors(dir, mask, v) {
  let result = 0;
  for (const {rank} of hullLevels(dir,mask)) {
    for (let s=1; s<=6; s++) {
      const a=rank[(v+s)%8], b=rank[(v+s+1)%8];
      if ((rank[v]-a)*(rank[v]-b)<0) result |= 1<<s;
    }
  }
  return result;
}
function testRaySectors() {
  // Two asymmetric rectangular octagons. Opposite oblique edges are parallel.
  for (const [a,b,c,d] of [[1,3,2,4],[2,2,1,3]]) {
    const V=[[a,0],[10-b,0],[10,b],[10,10-c],[10-c,10],[d,10],[0,10-d],[0,a]];
    for (let dir=0;dir<4;dir++) {
      const dx=V[dir+1][0]-V[dir][0], dy=V[dir+1][1]-V[dir][1];
      const q=V.map(([x,y])=>dx*y-dy*x);
      let mask=0;
      for(let i=0;i<8;i++) for(let j=i+1;j<8;j++) if(q[i]===q[j]) mask |= chord(i,j);
      for(let v=0;v<8;v++) if(!(mask & star[v])) {
        let actual=0;
        for(let s=1;s<=6;s++) if((q[v]-q[(v+s)%8])*(q[v]-q[(v+s+1)%8])<0) actual |= 1<<s;
        assert(count(actual)===1 && (actual & raySectors(dir,mask,v))===actual);
      }
    }
  }
}
function runCompanions(marks) {
  const rows = [[boundary,edges,short]];
  [...finite,...marks].forEach((mask,id) => {
    rows.push([mask,...indices.map(v => {
      if (star[v]&mask) return 0;
      const possible = id<128 ? sectors(v,mask) : raySectors(id-128,mask,v);
      assert(possible !== 0);
      return possible;
    })]);
  });
  const child=spawnSync(process.env.COMPANION_CHECKER, [], {
    input:rows.map(r=>r.join(' ')).join('\n')+'\n', encoding:'utf8',maxBuffer:64*1024*1024});
  if (child.error) throw child.error;
  assert.equal(child.status,0,child.stderr);
  const [nodes,leaves,partnered]=child.stderr.trim().split(/\s+/).map(Number);
  assert(Number.isSafeInteger(nodes) && Number.isSafeInteger(leaves));
  stats.nodes += nodes;
  stats.partnered=(stats.partnered ?? 0)+partnered;
  const rowsOut=child.stdout.trim() ? child.stdout.trim().split('\n') : [];
  assert.equal(rowsOut.length,leaves);
  for(const row of rowsOut) {
    const witnesses=row.trim().split(/\s+/).map(Number);
    assert.equal(witnesses.length,13);
    stats.covered++;
    if(compatible(witnesses)) {
      stats.ordered++;
      if(stats.ordered===1)console.log('First surviving assignment',JSON.stringify(witnesses));
    }
  }
}
testRaySectors();
for (const a of directions[0]) for (const b of directions[1])
for (const c of directions[2]) for (const d of directions[3]) {
  const marks = [a, b, c, d];
  if (count(union(marks)) !== marks.reduce((s, m) => s + count(m), 0)) continue;
  // Each remaining line through the vertex uses at least two residual witnesses
  // and can contain at most one of the unused marked directions.
  if (star.some(row => marks.filter(m => !(row & m)).length > Math.floor((n-15)/2))) continue;
  // The three-boundary branch is small enough to retain every labeling.
  if (n === 21 && boundary !== 3 && !canonicalDirections(marks)) continue;
  if (nativeControl || boundary===0 || boundary===1) {
    // Two full directions force antipodal invariance of every direction mask.
    const halfTurn=transforms.find(({image})=>indices.every(v=>image.get(edgeBits[v])===edgeBits[(v+4)%8]));
    if (!nativeControl && marks.filter(m=>count(m)===4).length>=2 && marks.some(m=>halfTurn.image.get(m)!==m)) continue;
    stats.directions++;
    runCompanions(marks);
    continue;
  }
  stats.directions++;
  if (first && stats.ordered) continue;
  fill(marks, union(marks), 0, finite.filter(m => (n !== 21 || !(m & edges)) && marks.every(q => count(q & m) <= 1)));
}
if (n === 18) assert.equal(stats.directions, 181);
if (nativeControl) assert.equal(stats.partnered,1944);
else if (boundary!==0 && boundary!==1) assert(stats.covered > 0);
if (!first) {
  if (boundary===0 || boundary===1) {
    assert.equal(stats.directions,96);
    assert(stats.partnered>0);
    assert.equal(stats.ordered,0);
  }
  if (n === 18) assert.equal(stats.compatible, 0);
  if (n === 19) {
    assert.equal(stats.covered, 882032);
    assert.equal(stats.pairPartitions, 72);
    assert.equal(stats.ordered, 0);
  }
  if (boundary === 3 && !nativeControl) {
    assert.equal(stats.covered, 108864);
    assert.equal(stats.separate, 16688);
    assert.equal(stats.compatible, 0);
  }
  if (boundary === 2) {
    assert.equal(stats.covered, 5761112);
    assert.equal(stats.compatible, 0);
  }
}
console.log(JSON.stringify({n, boundary, order: reverse ? 'reverse' : 'forward', ...stats}));


