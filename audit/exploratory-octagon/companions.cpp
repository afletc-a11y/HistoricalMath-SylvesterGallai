// Enumerate witnesses for one octagonal direction tuple. The caller supplies
// the chord masks and allowed ray sectors for the 128 finite types and four
// directions. Only finite types may be selected in recursive calls.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>

using Types = __uint128_t;
using Mask = unsigned;
using Needs = std::array<unsigned char,13>;
constexpr int finite = 128, types = 132;
constexpr Mask all = (1u << 28) - 1;
Types bit(int i) { return Types(1) << i; }
int size(Types bits) {
  return __builtin_popcountll(uint64_t(bits)) + __builtin_popcountll(uint64_t(bits >> 64));
}
int first(Types bits) {
  return uint64_t(bits) ? __builtin_ctzll(uint64_t(bits)) : 64 + __builtin_ctzll(uint64_t(bits >> 64));
}
Mask mask[types], edges, shorts;
int sector[types][8], residual[types], pairSectors[types][types], selected[13];
Types byChord[28], allowed[types], companion[types][8];
uint64_t nodes = 0, leaves = 0, partnered = 0;
bool chordControl = false;
int centerType;

Needs add(int depth, int id, const Needs &old) {
  assert(depth>=0 && depth<13);
  Needs next = old;
  next[depth] = residual[id];
  for (int k=0; k<depth; k++) {
    unsigned shared = pairSectors[id][selected[k]];
    next[k] &= ~shared;
    next[depth] &= ~shared;
  }
  selected[depth] = id;
  return next;
}
// Find disjoint pairs of labels on the residual lines of all eight vertices.
// Every block has two or three labels, all in one open angular sector.
using Labels = unsigned;
struct Groups { std::array<Labels,3> blocks{}; };
struct VertexChoices { int count=0; std::array<Groups,25> choices{}; };
bool freeBlock(Labels group, const Labels used[13]) {
  for (Labels b=group; b; b&=b-1) if (used[__builtin_ctz(b)] & group) return false;
  return true;
}
void toggleBlock(Labels group, Labels used[13]) {
  for (Labels b=group; b; b&=b-1) {
    int i=__builtin_ctz(b);
    used[i] ^= group ^ (1u<<i);
  }
}
void groupVertex(int v, Labels remaining, const Labels used[13],
                 Groups groups, int k, VertexChoices &out) {
  if (!remaining) { assert(out.count<25); out.choices[out.count++]=groups; return; }
  int a=__builtin_ctz(remaining);
  Labels others=remaining & (remaining-1);
  for (Labels bits=others;bits;bits&=bits-1) {
    int b=__builtin_ctz(bits);
    Labels pair=(1u<<a)|(1u<<b);
    int common=sector[selected[a]][v] & sector[selected[b]][v];
    if (!common || !freeBlock(pair,used)) continue;
    groups.blocks[k]=pair;
    groupVertex(v,remaining^pair,used,groups,k+1,out);
    for (Labels third=bits&(bits-1);third;third&=third-1) {
      int c=__builtin_ctz(third);
      Labels triple=pair|(1u<<c);
      if (!(common & sector[selected[c]][v]) || !freeBlock(triple,used)) continue;
      groups.blocks[k]=triple;
      groupVertex(v,remaining^triple,used,groups,k+1,out);
    }
  }
}
bool simultaneous(int i, const VertexChoices (&choices)[8], Labels used[13]) {
  if (i==8) return true;
  for(int j=0;j<choices[i].count;j++) {
    const auto &blocks=choices[i].choices[j].blocks;
    bool ok=true;
    for(auto group:blocks) if(!freeBlock(group,used)) {ok=false;break;}
    if(!ok) continue;
    for(auto group:blocks) toggleBlock(group,used);
    if(simultaneous(i+1,choices,used)) return true;
    for(auto group:blocks) toggleBlock(group,used);
  }
  return false;
}
bool canGroup() {
  Labels used[13]{};
  toggleBlock(15,used); // Four marked directions share the base.
  for(int i=0;i<13;i++) for(int j=i+1;j<13;j++) {
    if(mask[selected[i]] & mask[selected[j]]) {
      used[i] |= 1u<<j; used[j] |= 1u<<i;
    }
  }
  VertexChoices choices[8];
  for(int v=0;v<8;v++) {
    Labels rest=0;
    for(int i=0;i<13;i++) if(residual[selected[i]] & (1<<v)) rest |= 1u<<i;
    int n=__builtin_popcount(rest);
    // At least seven lines through this vertex meet another hull vertex.
    // At q<=4, there are at least eight determined lines through it.
    if(n<2 || n>6) return false;
    groupVertex(v,rest,used,{},0,choices[v]);
    if(!choices[v].count) return false;
  }
  std::sort(choices,choices+8,[](const auto &a,const auto &b){return a.count<b.count;});
  return simultaneous(0,choices,used);
}

void search(int depth, Mask covered, Types candidates, const Needs &need) {
  nodes++;
  Mask missing = all ^ covered;
  int slots = (chordControl ? 10 : 13)-depth;
  if (__builtin_popcount(missing) > 3*slots + int(bool(candidates & bit(centerType))) ||
      __builtin_popcount(missing & shorts) > 2*slots) return;
  Types pivot = candidates;
  int fewest = size(pivot);
  auto require = [&](Types options) {
    options &= candidates;
    int n = size(options);
    if (n < fewest) { fewest=n; pivot=options; }
    return n != 0 && slots != 0;
  };
  for (Mask todo=missing; todo; todo &= todo-1)
    if (!require(byChord[__builtin_ctz(todo)])) return;
  for (int k=0; !chordControl && k<depth; k++)
    for (unsigned todo=need[k]; todo; todo &= todo-1)
      if (!require(companion[selected[k]][__builtin_ctz(todo)])) return;
  if (!slots) {
    partnered++;
    if (chordControl) return;
    if (!canGroup()) return;
    leaves++;
    for (int id : selected) std::cout << mask[id] << ' ';
    std::cout << '\n';
    return;
  }
  for (Types options=pivot; options; options &= options-1) {
    int id=first(options);
    Types next = candidates & allowed[id];
    for (Mask doubled = covered & mask[id]; doubled; doubled &= doubled-1)
      next &= ~byChord[__builtin_ctz(doubled)];
    auto child=add(depth,id,need);
    search(depth+1,covered | mask[id],next,child);
    candidates &= ~bit(id);
  }
}
void testGroups() {
  Labels used[13]{};
  for (int i=0; i<6; i++) {
    selected[i]=i;
    sector[i][0]=2;
  }
  VertexChoices six;
  groupVertex(0,63,used,{},0,six);
  assert(six.count==25);
  toggleBlock(3,used);
  VertexChoices two;
  groupVertex(0,3,used,{},0,two);
  assert(two.count==0);
  toggleBlock(3,used);
  sector[0][0]=4;
  VertexChoices disjoint;
  groupVertex(0,3,used,{},0,disjoint);
  assert(disjoint.count==0);
}
int main() {
  testGroups();
  int boundary;
  if (!(std::cin >> boundary >> edges >> shorts)) return 2;
  chordControl = boundary==3;
  assert(chordControl || boundary==0 || boundary==1);
  Types interior=0;
  for (int i=0; i<types; i++) {
    std::cin >> mask[i];
    for (int v=0; v<8; v++) {
      std::cin >> sector[i][v];
      if (sector[i][v]) residual[i] |= 1<<v;
    }
    if (i>=finite) continue;
    if (!(mask[i] & edges)) interior |= bit(i);
    if (__builtin_popcount(mask[i])==4) centerType=i;
    for (Mask b=mask[i]; b; b &= b-1) byChord[__builtin_ctz(b)] |= bit(i);
  }
  if (!std::cin) return 2;
  for (int i=0; i<types; i++) for (int j=0; j<types; j++) {
    if (j<finite && __builtin_popcount(mask[i]&mask[j])<=1) allowed[i] |= bit(j);
    if ((i>=finite && j>=finite) || (mask[i]&mask[j])) continue;
    for (int v=0; v<8; v++) if (sector[i][v] & sector[j][v]) {
      pairSectors[i][j] |= 1<<v;
      if (j<finite) companion[i][v] |= bit(j);
    }
  }
  Mask covered=0;
  Needs need{};
  for (int k=0; k<4; k++) {
    need=add(k,finite+k,need);
    covered |= mask[finite+k];
    interior &= allowed[finite+k];
  }
  if (boundary==0 || chordControl) search(4,covered,interior,need);
  else for (int i=0; i<finite; i++) if (__builtin_popcount(mask[i])==1 && (mask[i]&edges)) {
    auto child=add(4,i,need);
    search(5,covered,interior & allowed[i],child);
  }
  std::cerr << nodes << ' ' << leaves << ' ' << partnered << '\n';
}
