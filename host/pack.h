// What blood/squeeze.blood does, in C++, for tests on a computer. On the board the Blood one is used.
#pragma once
#include <stdint.h>
static uint32_t slot(uint32_t v) { return (v >> 10) * 2654435761u >> 28; }
extern "C" uint32_t blood_pack(const uint32_t *w, uint32_t, uint32_t *to, uint32_t room) {
  uint32_t seen[16] = {}, *o = to, *const stop = to + room - 3; uint64_t bits = 0; int n = 0;
  auto add = [&](uint64_t v, int c) { bits |= v << n; n += c; if (n >= 32) { *o++ = (uint32_t)bits; bits >>= 32; n -= 32; } };
  for (int i = 0; i < 1024; ++i) {
    const uint32_t v = w[i], s = slot(v), was = seen[s];
    if (!v) add(0, 2); else if (was == v) add(1 | s << 2, 6);
    else { if (!((was ^ v) >> 10)) add(2 | s << 2 | (v & 1023) << 6, 16); else { add(3, 2); add(v, 32); } seen[s] = v; }
    if (o >= stop) return 0;
  }
  if (n) *o++ = (uint32_t)bits;
  return o - to;
}
extern "C" uint32_t blood_unpack(const uint32_t *from, uint32_t words, uint32_t *w, uint32_t) {
  uint32_t seen[16] = {}, at = 0; uint64_t bits = 0; int n = 0;
  auto take = [&](int c) { if (n < c) { bits |= (uint64_t)(at < words ? from[at] : 0) << n; ++at; n += 32; } const uint32_t v = (uint32_t)(bits & ((1ull << c) - 1)); bits >>= c; n -= c; return v; };
  for (int i = 0; i < 1024; ++i) {
    const uint32_t k = take(2); uint32_t v = 0;
    if (k == 1) v = seen[take(4)]; else if (k == 2) { const uint32_t s = take(4); v = seen[s] = (seen[s] & ~1023u) | take(10); } else if (k == 3) { v = take(32); seen[slot(v)] = v; }
    w[i] = v;
  }
  return at <= words;
}
