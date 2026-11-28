// Exhaust the necessary incidences in Part L. Run with Node.js, with optional --reverse.
// Hull vertices are indexed 0..7. Bits 0..27 represent their unordered pairs.
import assert from 'node:assert/strict';

const reverse = process.argv.includes('--reverse');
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

const stats = {directions: 0, nodes: 0, covered: 0, compatible: 0};
// Blocks with two or more witnesses on a single known line.
// The base, the hull chords, and the residual lines at different vertices
// are different lines. Two witness labels cannot occur together twice.
function compatible(witnesses) {
  const blocks = [[0, 1, 2, 3]];
  for (const i of indices) {
    const residual = [];
    for (const [label, mask] of witnesses.entries()) {
      if (!(mask & star[i])) residual.push(label);
    }
    if (residual.length === 1 || residual.length > 3) return false;
    if (residual.length) blocks.push(residual);
    for (let j = i + 1; j < 8; j++) {
      const labels = [];
      for (const [label, mask] of witnesses.entries()) {
        if (mask & chord(i, j)) labels.push(label);
      }
      assert(labels.length === 1 || labels.length === 2);
      if (labels.length === 2) blocks.push(labels);
    }
  }
  const used = new Set();
  for (const labels of blocks) {
    for (let i = 0; i < labels.length; i++) {
      for (let j = i + 1; j < labels.length; j++) {
        const key = 10 * labels[i] + labels[j];
        if (used.has(key)) return false;
        used.add(key);
      }
    }
  }
  return true;
}

const pivotBits = Array.from({length: 28}, (_, i) => 1 << i);
if (reverse) pivotBits.reverse();
function fill(witnesses, covered, twice, candidates) {
  stats.nodes++;
  const missing = allChords ^ covered;
  const slots = 10 - witnesses.length;
  if (!slots) {
    if (!missing) {
      stats.covered++;
      if (compatible(witnesses)) {
        stats.compatible++;
        console.log('Surviving assignment', witnesses);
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
  if (star.some(row => marks.filter(m => !(row & m)).length > 1)) continue;
  stats.directions++;
  fill(marks, union(marks), 0, finite.filter(m => marks.every(q => count(q & m) <= 1)));
}
assert.equal(stats.directions, 181);
assert(stats.covered > 0);
assert.equal(stats.compatible, 0);
console.log(JSON.stringify({order: reverse ? 'reverse' : 'forward', ...stats}));
