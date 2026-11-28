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

const stats = {directions: 0, nodes: 0, covered: 0, compatible: 0, pairPartitions: 0};
// Blocks with two or more witnesses on a single known line.
// The base, the hull chords, and the residual lines at different vertices
// are different lines. Two witness labels cannot occur together twice.
function compatible(witnesses) {
  const available = Array.from({length: witnessCount}, (_, i) => ((1 << witnessCount) - 1) ^ (1 << i));
  const free = block => block.every((x,i) => block.slice(i+1).every(y => available[x] & (1 << y)));
  function toggle(block) {
    for (const x of block) for (const y of block) if (x !== y) available[x] ^= 1 << y;
  }
  toggle([0,1,2,3]);
  const split = [];
  for (const i of indices) {
    const residual = [];
    for (const [label, mask] of witnesses.entries()) if (!(mask & star[i])) residual.push(label);
    if (residual.length === 1 || residual.length > n - 15) return false;
    if (residual.length === 4) split.push(residual);
    else if (residual.length) {
      if (!free(residual)) return false;
      toggle(residual);
    }
    for (let j = i+1; j < 8; j++) {
      const on = [];
      for (const [label, mask] of witnesses.entries()) if (mask & chord(i,j)) on.push(label);
      assert(on.length === 1 || on.length === 2);
      if (on.length === 2) {
        if (!free(on)) return false;
        toggle(on);
      }
    }
  }
  function partitionPairs() {
    const x = available.findIndex(row => row !== 0);
    if (x === -1) return true;
    const y = 31 - Math.clz32(available[x] & -available[x]);
    const common = available[x] & available[y];
    for (let z=0; z<witnessCount; z++) if (common & (1 << z)) {
      const blocks = [[x,y,z]];
      for (let w=z+1; w<witnessCount; w++) if (available[z] & common & (1 << w)) blocks.push([x,y,z,w]);
      for (const block of blocks) {
        toggle(block);
        if (partitionPairs()) return true;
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
    const [a,b,c,d] = split[i];
    for (const [left,right] of [[[a,b],[c,d]],[[a,c],[b,d]],[[a,d],[b,c]]]) {
      if (!free(left) || !free(right)) continue;
      toggle(left); toggle(right);
      if (placeSplit(i+1)) return true;
      toggle(right); toggle(left);
    }
    return false;
  }
  const passed = placeSplit(0);
  if (localPassed) stats.compatible++;
  return passed;
}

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
        stats.pairPartitions++;
        if (stats.pairPartitions === 1) console.log('First surviving assignment', witnesses);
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
    if (first && stats.pairPartitions) return;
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
  if (first && stats.pairPartitions) continue;
  fill(marks, union(marks), 0, finite.filter(m => marks.every(q => count(q & m) <= 1)));
}
if (n === 18) assert.equal(stats.directions, 181);
assert(stats.covered > 0);
if (n === 18) assert.equal(stats.compatible, 0);
console.log(JSON.stringify({n, order: reverse ? 'reverse' : 'forward', ...stats}));
