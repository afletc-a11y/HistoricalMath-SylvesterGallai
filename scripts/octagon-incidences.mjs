// Test the necessary incidences for an octagonal hull at n=18 or 19.
// Hull vertices are indexed 0..7. Bits 0..27 represent their unordered pairs.
import assert from 'node:assert/strict';

const reverse = process.argv.includes('--reverse');
const n = process.argv.includes('--nineteen') ? 19 : 18;
const witnessCount = n - 8;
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

const stats = {directions: 0, nodes: 0, covered: 0, compatible: 0, pairPartitions: 0, ordered: 0};
// Blocks with two or more witnesses on a single known line.
// The base, the hull chords, and the residual lines at different vertices
// are different lines. Two witness labels cannot occur together twice.
// Once all determined lines are specified, the lines through each direction
// are the levels of a real linear functional on the fifteen finite points.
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
    if (residual.length === 4) split.push([i, residual]);
    else if (residual.length) {
      if (!free(residual)) return false;
      toggle(residual);
      lines.push([i,...residual.map(z=>8+z)]);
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
    const [vertex, residual] = split[i];
    const [a,b,c,d] = residual;
    for (const [left,right] of [[[a,b],[c,d]],[[a,c],[b,d]],[[a,d],[b,c]]]) {
      if (!free(left) || !free(right)) continue;
      toggle(left); toggle(right);
      lines.push([vertex,...left.map(z=>8+z)], [vertex,...right.map(z=>8+z)]);
      if (placeSplit(i+1)) return true;
      lines.pop(); lines.pop();
      toggle(right); toggle(left);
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
    [2,2],[4,2],[4,4],[2,4],[3,3],[3,0],[3,6]].slice(0,4+witnessCount);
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
checkProjectionExample();

const pivotBits = Array.from({length: 28}, (_, i) => 1 << i);
if (reverse) pivotBits.reverse();
function fill(witnesses, covered, twice, candidates) {
  stats.nodes++;
  const missing = allChords ^ covered;
  const slots = witnessCount - witnesses.length;
  if (!slots) {
    if (!missing) {
      stats.covered++;
      if (compatible(witnesses)) {
        stats.ordered++;
        if (stats.ordered === 1) console.log('First surviving assignment', witnesses);
      }
    }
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

for (const a of directions[0]) for (const b of directions[1])
for (const c of directions[2]) for (const d of directions[3]) {
  const marks = [a, b, c, d];
  if (count(union(marks)) !== marks.reduce((s, m) => s + count(m), 0)) continue;
  // All unused witnesses at a vertex lie on one line, which has just one direction.
  if (star.some(row => marks.filter(m => !(row & m)).length > (n === 18 ? 1 : 2))) continue;
  stats.directions++;
  if (first && stats.ordered) continue;
  fill(marks, union(marks), 0, finite.filter(m => marks.every(q => count(q & m) <= 1)));
}
if (n === 18) assert.equal(stats.directions, 181);
assert(stats.covered > 0);
if (n === 18) assert.equal(stats.compatible, 0);
console.log(JSON.stringify({n, order: reverse ? 'reverse' : 'forward', ...stats}));
