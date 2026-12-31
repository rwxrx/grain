// Runs random arithmetic, loads, stores and branches, and prints a fingerprint of every register.
// Build it against two versions of vm.h: the output must match.
#ifndef VM
#define VM "../Grain/vm.h"
#endif
#include VM
#include <cstdio>
#include <vector>
static std::vector<uint8_t> card(vm::RAM); static uint32_t s = 7;
static uint32_t rnd() { s ^= s << 13; s ^= s >> 17; s ^= s << 5; return s; }
namespace vm { void store(int p, const uint8_t *f) { memcpy(&card[p * PAGE], f, PAGE); } void leave(int, const uint8_t *) {} void fetch(int p, uint8_t *t) { memcpy(t, &card[p * PAGE], PAGE); }
bool original(int, uint8_t *) { return false; } const uint8_t *direct(int) { return nullptr; } const uint8_t *same(int) { return nullptr; } void output(char) {} int input() { return -1; } bool inputReady() { return false; } uint32_t micros32() { return 0; } void service(uint32_t) {} }
static vm::Machine m; static uint8_t mem[24 * 4096];
int main() {
  uint64_t h = 1469598103934665603ull; const uint32_t odd[8] = {0, 1, ~0u, 0x80000000u, 0x7fffffff, 2, 0xfffffffe, 0x8000};
  for (int t = 0; t < 4000; ++t) {
    m.begin(mem, 24, 0); std::vector<uint32_t> p;
    for (int i = 0; i < 1500; ++i) {
      uint32_t d = 1 + rnd() % 25, a = rnd() % 26, b = rnd() % 26, f = rnd() % 8, k = rnd() % 10, w = 0;
      if (k < 3) w = (f == 0 || f == 5 ? rnd() % 2 << 30 : 0) | b << 20 | a << 15 | f << 12 | d << 7 | 0x33;
      else if (k < 5) w = 1u << 25 | b << 20 | a << 15 | f << 12 | d << 7 | 0x33;
      else if (k < 7) w = (f == 1 ? rnd() % 32 << 20 : f == 5 ? (rnd() % 32 | rnd() % 2 << 10) << 20 : rnd() << 20) | a << 15 | f << 12 | d << 7 | 0x13;
      else if (k == 7) { const uint32_t z[5] = {0, 1, 2, 4, 5}; w = rnd() << 20 | (26 + rnd() % 5) << 15 | z[rnd() % 5] << 12 | d << 7 | 3; }
      else if (k == 8) w = rnd() % 128 << 25 | b << 20 | (26 + rnd() % 5) << 15 | rnd() % 3 << 12 | rnd() % 32 << 7 | 0x23;
      else { const uint32_t z[6] = {0, 1, 4, 5, 6, 7}, q[4] = {0x37, 0x17, 0x2f, 0x63}, o = q[rnd() % 4]; if (o == 0x63) w = b << 20 | a << 15 | z[rnd() % 6] << 12 | (2 + rnd() % 4) * 4 << 7 | o; // skips a few
        else if (o == 0x2f) { const uint32_t y[9] = {0, 1, 4, 8, 12, 16, 20, 24, 28}; w = y[rnd() % 9] << 27 | b << 20 | 31 << 15 | 2 << 12 | d << 7 | o; } else w = (rnd() & 0xfffff000) | d << 7 | o; }
      p.push_back(w);
    }
    for (size_t i = 0; i < p.size() * 4; ++i) m.poke(i, p[i / 4] >> (i % 4 * 8));
    for (int i = 1; i < 26; ++i) m.cpu.r[i] = rnd() % 3 ? rnd() : odd[rnd() % 8];
    for (int i = 26; i < 31; ++i) m.cpu.r[i] = vm::BASE + 0x10000 + rnd() % 0x40000; m.cpu.r[31] = vm::BASE + 0x20000 + rnd() % 1000 * 4;
    for (int n = 0; n < 40; ++n) { m.run(100); if (m.cpu.pc == 0) break; } // every program ends in a trap
    for (int i = 0; i < 32; ++i) h = (h ^ m.cpu.r[i]) * 1099511628211ull; h = (h ^ m.cpu.pc ^ m.cpu.mcause ^ (uint64_t)m.cpu.mepc << 32) * 1099511628211ull; h ^= m.stores * 31 + m.fetches; h = (h ^ m.cpu.cycle) * 1099511628211ull; if (m.cpu.pc) puts("a program did not end");
    for (int i = 0; i < 0x50000; i += 97) h = (h ^ m.peek(0x10000 + i)) * 1099511628211ull;
  }
  // Copies, fills and moves of every size and overlap, against the same thing done simply
  m.begin(mem, 24, 0); std::vector<uint8_t> plain(vm::RAM / 8); for (size_t i = 0; i < plain.size(); ++i) m.poke(i, plain[i] = rnd());
  for (int t = 0; t < 20000; ++t) {
    const uint32_t kind = rnd() % 3, n = rnd() % 4 ? rnd() % 300 : rnd() % 20000, to = 4096 + rnd() % (plain.size() - 30000); uint32_t from = 4096 + rnd() % (plain.size() - 30000);
    if (kind == 2 && rnd() % 2) from = to + rnd() % 600 - 300;
    if (!kind && from < to + n && to < from + n) continue; // memcpy may not overlap
    const uint32_t code[2] = {kind << 12 | 0x0b, 0}; memcpy(plain.data(), code, 8); for (int i = 0; i < 8; ++i) m.poke(i, plain[i]);
    m.cpu.pc = vm::BASE; m.cpu.r[10] = vm::BASE + to; m.cpu.r[11] = kind == 1 ? rnd() : vm::BASE + from; m.cpu.r[12] = n;
    if (kind == 1) memset(&plain[to], m.cpu.r[11], n); else memmove(&plain[to], &plain[from], n);
    m.cpu.mepc = 0; for (int i = 0; i < 3 && m.cpu.pc; ++i) m.run(1); // it ends in a trap
    if (m.cpu.mepc != vm::BASE + 4) { puts("a copy did not finish"); return 1; }
    for (uint32_t i = to - 64; i < to + n + 64; ++i) if (m.peek(i) != plain[i]) { printf("copy %d is wrong\n", t); return 1; }
  }
  for (size_t i = 8; i < plain.size(); ++i) if (m.peek(i) != plain[i]) { puts("the copies differ"); return 1; }
  printf("%016llx, last cause %u, %u stores\n", (unsigned long long)h, m.cpu.mcause, m.stores);
}
