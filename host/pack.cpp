// Checks the squeezer in Grain/squeeze.h: a plainer version of it must give the same words, every page must come
// back as it was, and damaged words must be noticed without reading or writing outside their place.
#include <algorithm>
#include <stdio.h>
#include <vector>
#include "../Grain/squeeze.h"
namespace vm { void cardWrite(int, const uint32_t *, int) {} void cardRead(int, uint32_t *, bool) {} int sameAs(uint32_t, uint32_t) { return -1; } void imagePage(int, uint8_t *) {} bool stale(int) { return false; } }
using vm::Squeezer;
static uint32_t luck = 1; static uint32_t rnd() { luck ^= luck << 13; luck ^= luck >> 17; return luck ^= luck << 5; }
static uint32_t plain(const uint32_t *w, uint32_t *to) {
  uint32_t seen[16] = {}, *o = to; uint64_t bits = 0; int n = 0;
  auto add = [&](uint64_t v, int c) { bits |= v << n; n += c; if (n >= 32) { *o++ = (uint32_t)bits; bits >>= 32; n -= 32; } };
  for (int i = 0; i < 1024; ++i) {
    const uint32_t v = w[i], s = (v >> 10) * 2654435761u >> 28, was = seen[s];
    if (!v) add(0, 2); else if (was == v) add(1 | s << 2, 6);
    else { if (!((was ^ v) >> 10)) add(2 | s << 2 | (v & 1023) << 6, 16); else { add(3, 2); add(v, 32); } seen[s] = v; }
    if (o >= to + 765) return 0;
  }
  if (n) *o++ = (uint32_t)bits;
  return o - to;
}
int main() {
  int fitted = 0, wrong = 0, missed = 0; constexpr int PAGES = 40000;
  for (int p = 0; p < PAGES; ++p) {
    uint32_t page[1024], a[768], b[768], back[1024 + 2]; const int zeros = rnd() % 101, near = rnd() % 101; uint32_t last = rnd(); int run = 0;
    for (auto &w : page) { if (!run && (int)(rnd() % 100) < zeros) run = 1 + rnd() % 40; if (run) { --run; w = 0; continue; } w = last = (int)(rnd() % 100) < near ? (rnd() % 3 ? last : (last & ~1023u) | rnd() % 1024) : rnd(); }
    const uint32_t n = Squeezer::pack(page, a), m = plain(page, b);
    if (n != m || memcmp(a, b, n * 4)) { ++wrong; continue; }
    if (!n) continue;
    ++fitted; back[0] = back[1025] = 0xfeedface;
    std::vector<uint32_t> exact(a, a + n); // so that a check for memory errors sees one read too many
    if (!Squeezer::unpack(exact.data(), n, back + 1) || memcmp(back + 1, page, 4096) || back[0] != 0xfeedface || back[1025] != 0xfeedface) ++wrong;
    const uint32_t cut = rnd() % n; std::vector<uint32_t> part(a, a + cut); if (Squeezer::unpack(part.data(), cut, back + 1)) ++missed;
    exact[rnd() % n] ^= 1u << rnd() % 32; Squeezer::unpack(exact.data(), n, back + 1); if (back[0] != 0xfeedface || back[1025] != 0xfeedface) ++wrong; // any answer will do, but it stays inside
  }
  printf("%d pages, %d of them shrank, %d wrong, %d cut short without noticing\n", PAGES, fitted, wrong, missed); return wrong || missed || fitted < PAGES / 4;
}
