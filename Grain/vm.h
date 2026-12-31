// SPDX-License-Identifier: MIT
// A small RISC-V computer (rv32ima, no memory protection), enough to run Linux, with 12 MB of memory
// of which only a part is really there. Memory is cut into 4 KB pages:
//   - the kernel's code is read straight from the program's own flash
//   - pages in use sit in frames in RAM
//   - the rest waits on the SD card (store and fetch below) and comes back when touched
// How each instruction behaves follows mini-rv32ima by Charles Lohr (MIT, BSD or CC0).
#pragma once
#include <stdint.h>
#include <string.h>
#ifndef VM_FAST
#define VM_FAST
#endif

namespace vm {

constexpr uint32_t BASE = 0x80000000u, RAM = 12u << 20, PAGE = 4096, PAGES = RAM / PAGE;

// Supplied by whoever uses this:
void store(int page, const uint8_t *from); // put a page away
void fetch(int page, uint8_t *to);         // bring it back
void leave(int page, const uint8_t *from); // a page that was put away before leaves RAM unchanged
bool original(int page, uint8_t *to);      // fill in a page as it is at power-on; false if it is empty
const uint8_t *direct(int page);           // where a page can be read as it is at power-on without copying, or null
const uint8_t *same(int page);             // the same for a page that was put away
void output(char c);                       // Linux printed this
int input();                               // the next key, or -1
bool inputReady();
uint32_t micros32();
void service(uint32_t at);                 // a program asks for something Linux does not know about: see Grain/home.h

struct Cpu {
  uint32_t r[32], pc, mstatus, cycle, cycleh, mscratch, mtvec, mie, mip, mepc, mtval, mcause;
  uint32_t reserved; // address that load-reserved is watching
  uint8_t mode;      // 3 is machine, 0 is user
  bool waiting;      // asleep until an interrupt
  uint64_t time, alarm;
};

class Machine {
public:
  Cpu cpu;
  uint32_t faults = 0, stores = 0, fetches = 0;
  uint8_t state[PAGES];  // see below
  enum { FRESH = 0, STORED = 1, REFERENCED = 2, DIRTY = 4, PRESENT = 8 };
  uint8_t touched[PAGES]; // for the memory map on the screen: 0 never, else fades from 255

  void begin(uint8_t *memory, int count, uint32_t deviceTree) {
    frames = memory; frameCount = count; hand = 0; freeFrames = count;
    memset(state, 0, sizeof state); memset(touched, 0, sizeof touched); memset(rd, 0, sizeof rd); memset(wr, 0, sizeof wr);
    memset(&cpu, 0, sizeof cpu);
    cpu.pc = BASE; cpu.r[11] = BASE + deviceTree; cpu.mode = 3; last = micros32();
  }

  // Forgets which pages are read straight from flash, so that touched says which are used from now on.
  void look() { for (int p = 0; p < (int)PAGES; ++p) if (!(state[p] & PRESENT)) rd[p] = nullptr, touched[p] = 0; code = nullptr; }
  uint8_t peek(uint32_t o) { return *readable(o); }
  void poke(uint32_t o, uint8_t v) { *writable(o) = v; }

  enum Result { RUNNING, ASLEEP, POWER_OFF, RESTART };
  Result run(int count);

private:
  const uint8_t *rd[PAGES]; // where to read each page right now, or null
  uint8_t *wr[PAGES];       // where to write it, or null
  uint8_t *frames; int frameCount, hand, freeFrames; int16_t owner[512];
  uint32_t last;

  const uint8_t *readable(uint32_t o) { const uint8_t *p = rd[o >> 12]; return (p ? p : need(o >> 12, false)) + (o & 4095); }
  uint8_t *writable(uint32_t o) { uint8_t *p = wr[o >> 12]; return (p ? p : (uint8_t *)need(o >> 12, true)) + (o & 4095); }

  // Frames are found again by their owner, so a page only needs its own flags.
  int frameOf(int page) { for (int i = 0; i < frameCount; ++i) if (owner[i] == page) return i; return -1; }

  // A page was touched that the fast tables do not allow.
  const uint8_t *need(int page, bool write) {
    ++faults; touched[page] = 255;
    uint8_t &s = state[page];
    if (s & PRESENT) { // only out of the tables, to see if it is still in use
      uint8_t *f = frames + frameOf(page) * PAGE;
      s |= REFERENCED; if (write) s |= DIRTY;
      rd[page] = f; if (s & DIRTY) wr[page] = f;
      return f;
    }
    if (!write) if (const uint8_t *d = s & STORED ? same(page) : direct(page)) return rd[page] = d;
    uint8_t *f = frames + takeFrame(page) * PAGE;
    if (s & STORED) { fetch(page, f); ++fetches; }
    else if (const uint8_t *d = direct(page)) memcpy(f, d, PAGE);
    else if (!original(page, f)) memset(f, 0, PAGE);
    s |= PRESENT | REFERENCED; if (write) s |= DIRTY;
    rd[page] = f; wr[page] = write ? f : nullptr;
    return f;
  }

  // The frames stand in a circle. The hand passes over pages used since its last visit once, and
  // takes the first that was not.
  int takeFrame(int page) {
    if (freeFrames) { int i = frameCount - freeFrames--; owner[i] = page; return i; }
    for (;;) {
      const int i = hand, p = owner[i]; hand = hand + 1 == frameCount ? 0 : hand + 1;
      uint8_t &s = state[p];
      if (s & REFERENCED) { s &= ~REFERENCED; rd[p] = nullptr; wr[p] = nullptr; code = nullptr; continue; }
      rd[p] = nullptr; wr[p] = nullptr; code = nullptr;
      if (s & DIRTY) { store(p, frames + i * PAGE); ++stores; s |= STORED; }
      else if (s & STORED) leave(p, frames + i * PAGE);
      s &= ~(DIRTY | PRESENT); owner[i] = page;
      return i;
    }
  }
  const uint8_t *code = nullptr; // the page the program is running from

  uint32_t load(uint32_t o, int size) { // slow way: any alignment
    uint32_t v = 0; for (int i = 0; i < size; ++i) v |= (uint32_t)*readable(o + i) << (8 * i); return v;
  }
  void save(uint32_t o, uint32_t v, int size) { for (int i = 0; i < size; ++i) *writable(o + i) = v >> (8 * i); }

  // Linux's own memcpy, memset and memmove (kind 0, 1, 2), done by the real chip. guest/build.py puts these
  // instructions in Linux. A page just touched is safe while one more is fetched, so two can be used at once.
  bool native(int kind) {
    uint32_t to = cpu.r[10] - BASE, from = cpu.r[11] - BASE, n = cpu.r[12];
    if (n > RAM || to > RAM - n || (kind != 1 && from > RAM - n)) return !n;
    if (kind == 2 && to > from && to - from < n) { // they overlap: from the end
      while (n) {
        uint32_t m = (to + n - 1) % PAGE + 1; const uint32_t k = (from + n - 1) % PAGE + 1; if (k < m) m = k; if (n < m) m = n;
        n -= m; uint8_t *d = writable(to + n); memmove(d, readable(from + n), m);
      }
      return true;
    }
    while (n) {
      uint32_t m = PAGE - to % PAGE; if (n < m) m = n;
      if (kind == 1) memset(writable(to), cpu.r[11], m);
      else { if (PAGE - from % PAGE < m) m = PAGE - from % PAGE; uint8_t *d = writable(to); memmove(d, readable(from), m); from += m; }
      to += m; n -= m;
    }
    return true;
  }

  uint32_t deviceLoad(uint32_t a) {
    switch (a) {
      case 0x10000000: return inputReady() ? input() : 0;
      case 0x10000005: return 0x60 | (inputReady() ? 1 : 0);
      case 0x1100bff8: return (uint32_t)cpu.time;
      case 0x1100bffc: return (uint32_t)(cpu.time >> 32);
    }
    return 0;
  }
  uint32_t csrRead(uint32_t n) {
    switch (n) {
      case 0x300: return cpu.mstatus; case 0x304: return cpu.mie; case 0x305: return cpu.mtvec; case 0x340: return cpu.mscratch;
      case 0x341: return cpu.mepc; case 0x342: return cpu.mcause; case 0x343: return cpu.mtval; case 0x344: return cpu.mip;
      case 0xC00: return cpu.cycle; case 0x301: return 0x40401101; case 0xF11: return 0xff0ff0ff; case 0x140: return input();
    }
    return 0;
  }
  void csrWrite(uint32_t n, uint32_t v) {
    switch (n) {
      case 0x300: cpu.mstatus = v; break; case 0x304: cpu.mie = v; break; case 0x305: cpu.mtvec = v; break; case 0x340: cpu.mscratch = v; break;
      case 0x341: cpu.mepc = v; break; case 0x342: cpu.mcause = v; break; case 0x343: cpu.mtval = v; break; case 0x344: cpu.mip = v; break;
      case 0x139: output((char)v); break;
    }
  }
};

// Every instruction jumps straight to its own piece of code, picked by its kind and its sub-kind. The
// place Linux is running from is a real pointer, looked up again only when it leaves the page or
// when the page may have moved.
// Built for speed, not size: each piece must end in its own jump to the next, not share one.
#pragma GCC push_options
#pragma GCC optimize("O2", "no-gcse", "no-crossjumping", "no-reorder-blocks-and-partition")
inline VM_FAST Machine::Result Machine::run(int count) {
  { // the clock counts real microseconds
    const uint32_t t = micros32(); cpu.time += (uint32_t)(t - last); last = t;
    if (cpu.alarm && cpu.time > cpu.alarm) { cpu.waiting = false; cpu.mip |= 1 << 7; } else cpu.mip &= ~(1u << 7);
    if (cpu.waiting) return ASLEEP;
  }
  static const void *jump[256]; // sub-kind (bits 12-14) and kind (bits 2-6), so that an instruction gives the place in bytes
  if (!jump[0]) {
    for (auto &x : jump) x = &&bad;
    for (int k = 0; k < 8; ++k) {
      static const void *const imm[8] = {&&addi, &&slli, &&slti, &&sltiu, &&xori, &&srxi, &&ori, &&andi};
      static const void *const reg[8] = {&&add, &&sll, &&slt, &&sltu, &&xor_, &&srx, &&or_, &&and_};
      static const void *const br[8] = {&&beq, &&bne, &&bad, &&bad, &&blt, &&bge, &&bltu, &&bgeu};
      static const void *const ld[8] = {&&lb, &&lh, &&lw, &&bad, &&lbu, &&lhu, &&bad, &&bad};
      static const void *const st[8] = {&&sb, &&sh, &&sw, &&bad, &&bad, &&bad, &&bad, &&bad};
      jump[k << 5 | 0x0D] = &&lui; jump[k << 5 | 0x05] = &&auipc; jump[k << 5 | 0x1B] = &&jal; jump[k << 5 | 0x19] = &&jalr;
      jump[k << 5 | 0x18] = br[k]; jump[k << 5 | 0x00] = ld[k]; jump[k << 5 | 0x08] = st[k]; jump[k << 5 | 0x04] = imm[k]; jump[k << 5 | 0x0C] = reg[k];
      jump[k << 5 | 0x03] = &&fence; jump[k << 5 | 0x1C] = &&system; jump[k << 5 | 0x0B] = &&atomic; if (k < 3) jump[k << 5 | 0x02] = &&own;
    }
  }
  uint32_t *const r = cpu.r;
  uint32_t pc = cpu.pc, trap = 0, tval = 0; // trap is the cause plus one
  Result result = RUNNING;
  int left = count;
  const uint8_t *ip = nullptr, *stop = nullptr;  // the next instruction, and the end of the page it is on
  const uint8_t *mark = nullptr;                 // instructions up to here are taken off left
  const char *table = (const char *)jump; asm("" : "+r"(table)); // kept in a register, not worked out each time
  uint32_t page = 0, ir = 0, v, o, where;
  code = nullptr;

// While running, pc is only worked out when it is needed: ip has already moved past this instruction.
#define VM_PC (page + PAGE - (uint32_t)(stop - ip) - 4)
// Counting is done where the program jumps, so run() may go on past count to the next jump or page.
#define VM_COUNT (left -= (int)(ip - mark) >> 2)
#define VM_NEXT do { if (ip == stop) goto crossed; ir = *(const uint32_t *)ip; ip += 4; goto **(const void *const *)(table + ((ir & 0x7C) | (ir >> 5 & 0x380)) * (sizeof(void *) / 4)); } while (0)
#define VM_RD (*(uint32_t *)((uint8_t *)r + (ir >> 5 & 124)))
#define VM_RS1 (*(const uint32_t *)((const uint8_t *)r + (ir >> 13 & 124)))
#define VM_RS2 (*(const uint32_t *)((const uint8_t *)r + (ir >> 18 & 124)))
#define VM_IMM ((int32_t)ir >> 20)
#define VM_SET(x) do { VM_RD = (x); r[0] = 0; VM_NEXT; } while (0)
#define VM_FAIL(cause) do { trap = (cause) + 1; goto fail; } while (0)
// After anything that can bring in a page, the one we run from may have been put away.
#define VM_CHECK do { if (!code) { pc = VM_PC + 4; VM_COUNT; goto enter; } } while (0)

  if ((cpu.mip & (1 << 7)) && (cpu.mie & (1 << 7)) && (cpu.mstatus & 8)) { trap = 0x80000008u; goto trapped; }

enter: // go to pc, wherever it is
  if (left <= 0) goto out;
  { const uint32_t at = pc - BASE;
    if (at >= RAM) { tval = pc; trap = 2; goto trapped; }
    if (at & 3) { tval = pc; trap = 1; goto trapped; }
    code = readable(at & ~4095u); stop = code + PAGE; page = pc & ~4095u; mark = ip = code + (at & 4095); }
  VM_NEXT;
crossed: pc = page + PAGE; VM_COUNT; goto enter;

lui: VM_SET(ir & 0xfffff000u);
auipc: VM_SET(VM_PC + (ir & 0xfffff000u));
addi: VM_SET(VM_RS1 + VM_IMM);
slli: VM_SET(VM_RS1 << (ir >> 20 & 31));
slti: VM_SET((int32_t)VM_RS1 < VM_IMM);
sltiu: VM_SET(VM_RS1 < (uint32_t)VM_IMM);
xori: VM_SET(VM_RS1 ^ VM_IMM);
srxi: if (ir >> 30 & 1) VM_SET((int32_t)VM_RS1 >> (ir >> 20 & 31)); VM_SET(VM_RS1 >> (ir >> 20 & 31));
ori: VM_SET(VM_RS1 | VM_IMM);
andi: VM_SET(VM_RS1 & VM_IMM);

#define VM_MUL (ir >> 25 & 1)
add: if (VM_MUL) VM_SET(VM_RS1 * VM_RS2); if (ir >> 30 & 1) VM_SET(VM_RS1 - VM_RS2); VM_SET(VM_RS1 + VM_RS2);
sll: if (VM_MUL) VM_SET((uint32_t)(((int64_t)(int32_t)VM_RS1 * (int32_t)VM_RS2) >> 32)); VM_SET(VM_RS1 << (VM_RS2 & 31));
slt: if (VM_MUL) VM_SET((uint32_t)(((int64_t)(int32_t)VM_RS1 * (uint64_t)VM_RS2) >> 32)); VM_SET((int32_t)VM_RS1 < (int32_t)VM_RS2);
sltu: if (VM_MUL) VM_SET((uint32_t)(((uint64_t)VM_RS1 * VM_RS2) >> 32)); VM_SET(VM_RS1 < VM_RS2);
xor_: if (VM_MUL) { const uint32_t a = VM_RS1, b = VM_RS2; VM_SET(!b ? ~0u : a == 0x80000000u && b == ~0u ? a : (uint32_t)((int32_t)a / (int32_t)b)); } VM_SET(VM_RS1 ^ VM_RS2);
srx: if (VM_MUL) { const uint32_t a = VM_RS1, b = VM_RS2; VM_SET(!b ? ~0u : a / b); } if (ir >> 30 & 1) VM_SET((int32_t)VM_RS1 >> (VM_RS2 & 31)); VM_SET(VM_RS1 >> (VM_RS2 & 31));
or_: if (VM_MUL) { const uint32_t a = VM_RS1, b = VM_RS2; VM_SET(!b ? a : a == 0x80000000u && b == ~0u ? 0 : (uint32_t)((int32_t)a % (int32_t)b)); } VM_SET(VM_RS1 | VM_RS2);
and_: if (VM_MUL) { const uint32_t a = VM_RS1, b = VM_RS2; VM_SET(!b ? a : a % b); } VM_SET(VM_RS1 & VM_RS2);

beq: if (VM_RS1 == VM_RS2) goto taken; VM_NEXT;
bne: if (VM_RS1 != VM_RS2) goto taken; VM_NEXT;
blt: if ((int32_t)VM_RS1 < (int32_t)VM_RS2) goto taken; VM_NEXT;
bge: if ((int32_t)VM_RS1 >= (int32_t)VM_RS2) goto taken; VM_NEXT;
bltu: if (VM_RS1 < VM_RS2) goto taken; VM_NEXT;
bgeu: if (VM_RS1 >= VM_RS2) goto taken; VM_NEXT;
taken: o = ((int32_t)(ir & 0x80000000u) >> 19) | (ir >> 20 & 0x7e0) | (ir >> 7 & 0x1e) | (ir << 4 & 0x800); goto hop;
jal: o = ((int32_t)(ir & 0x80000000u) >> 11) | (ir >> 20 & 0x7fe) | (ir >> 9 & 0x800) | (ir & 0xff000);
  VM_RD = VM_PC + 4; r[0] = 0;
hop: { // o bytes from this instruction; usually still on the same page
    const uint32_t to = PAGE - 4 - (uint32_t)(stop - ip) + o; VM_COUNT;
    if (to < PAGE && !(to & 3) && left > 0) { mark = ip = stop - PAGE + to; VM_NEXT; }
    pc = page + to; goto enter; }
jalr: { const uint32_t to = (VM_RS1 + VM_IMM) & ~1u; VM_RD = VM_PC + 4; r[0] = 0; VM_COUNT;
    if (to - page < PAGE && !(to & 3) && left > 0) { mark = ip = stop - PAGE + (to - page); VM_NEXT; }
    pc = to; goto enter; }

// Loads and stores: straight through the table when the page is here and the address is even enough.
#define VM_LOAD(type, bytes) do { where = VM_RS1 + VM_IMM; o = where - BASE; if (o < RAM - 3 && !(o & (bytes - 1))) { const uint8_t *p = rd[o >> 12]; if (p) VM_SET(*(const type *)(p + (o & 4095))); } } while (0)
lb: VM_LOAD(int8_t, 1); goto slowLoad;
lh: VM_LOAD(int16_t, 2); goto slowLoad;
lw: VM_LOAD(uint32_t, 4); goto slowLoad;
lbu: VM_LOAD(uint8_t, 1); goto slowLoad;
lhu: VM_LOAD(uint16_t, 2);
slowLoad: { const int f3 = ir >> 12 & 7;
    if (o < RAM - 3) { v = load(o, 1 << (f3 & 3)); if (f3 == 0) v = (int8_t)v; else if (f3 == 1) v = (int16_t)v; }
    else if (where >= 0x10000000 && where < 0x12000000) v = deviceLoad(where);
    else { tval = where; VM_FAIL(5); }
    VM_RD = v; r[0] = 0; VM_CHECK; VM_NEXT; }

#define VM_STORE(type, bytes) do { where = VM_RS1 + (((int32_t)ir >> 25 << 5) | (ir >> 7 & 31)); o = where - BASE; if (o < RAM - 3 && !(o & (bytes - 1))) { uint8_t *p = wr[o >> 12]; if (p) { *(type *)(p + (o & 4095)) = (type)VM_RS2; VM_NEXT; } } } while (0)
sb: VM_STORE(uint8_t, 1); goto slowStore;
sh: VM_STORE(uint16_t, 2); goto slowStore;
sw: VM_STORE(uint32_t, 4);
slowStore: { const uint32_t b = VM_RS2;
    if (o < RAM - 3) save(o, b, 1 << (ir >> 12 & 3));
    else if (where >= 0x10000000 && where < 0x12000000) {
      if (where == 0x10000000) output((char)b);
      else if (where == 0x10002000) service(b - BASE);
      else if (where == 0x11004000) cpu.alarm = (cpu.alarm & ~0xffffffffull) | b;
      else if (where == 0x11004004) cpu.alarm = (cpu.alarm & 0xffffffffull) | (uint64_t)b << 32;
      else if (where == 0x11100000) { result = b == 0x7777 ? RESTART : POWER_OFF; pc = VM_PC + 4; VM_COUNT; goto out; }
    } else { tval = where; VM_FAIL(7); }
    VM_CHECK; VM_NEXT; }

fence: // the program may have changed: a page run from flash may now be a copy
  pc = VM_PC + 4; VM_COUNT; goto enter;

system: { const uint32_t n = ir >> 20, f3 = ir >> 12 & 7;
    if (f3 & 3) {
      const uint32_t with = f3 & 4 ? ir >> 15 & 31 : VM_RS1, old = csrRead(n);
      csrWrite(n, (f3 & 3) == 1 ? with : (f3 & 3) == 2 ? old | with : old & ~with);
      VM_SET(old);
    }
    if (n == 0x105) { cpu.mstatus |= 8; cpu.waiting = true; pc = VM_PC + 4; VM_COUNT; result = ASLEEP; goto out; } // wait for an interrupt
    if ((n & 0xff) == 0x02) { // return from a trap
      const uint32_t s = cpu.mstatus, m = cpu.mode;
      cpu.mstatus = (s & 0x80) >> 4 | m << 11 | 0x80; cpu.mode = s >> 11 & 3; pc = cpu.mepc; VM_COUNT; goto enter;
    }
    tval = VM_PC; VM_FAIL(n == 0 ? (cpu.mode ? 11 : 8) : n == 1 ? 3 : 2); }

atomic: { const uint32_t a = VM_RS1, b = VM_RS2, op = ir >> 27; o = a - BASE;
    if (o >= RAM - 3 || (o & 3)) { tval = a; VM_FAIL(7); }
    if (op == 2) { v = *(const uint32_t *)readable(o); cpu.reserved = o; }
    else if (op == 3) { v = cpu.reserved != o; if (!v) *(uint32_t *)writable(o) = b; cpu.reserved = ~0u; }
    else {
      uint32_t *p = (uint32_t *)writable(o), w = b; v = *p;
      if (op == 0) w += v; else if (op == 4) w ^= v; else if (op == 12) w &= v; else if (op == 8) w |= v;
      else if (op == 16) w = (int32_t)b < (int32_t)v ? b : v; else if (op == 20) w = (int32_t)b > (int32_t)v ? b : v;
      else if (op == 24) w = b < v ? b : v; else if (op == 28) w = b > v ? b : v;
      else if (op != 1) { tval = VM_PC; VM_FAIL(2); }
      *p = w;
    }
    VM_RD = v; r[0] = 0; VM_CHECK; VM_NEXT; }

own: if (!native(ir >> 12 & 7)) { tval = r[10]; VM_FAIL(7); } VM_CHECK; VM_NEXT; // an instruction only Grain has

bad: tval = VM_PC; trap = 3;
fail: pc = VM_PC; VM_COUNT;
trapped:
  cpu.mcause = trap - 1; cpu.mtval = trap & 0x80000000u ? 0 : tval; cpu.mepc = pc;
  cpu.mstatus = (cpu.mstatus & 8) << 4 | (uint32_t)cpu.mode << 11;
  pc = cpu.mtvec; cpu.mode = 3;
out:
  cpu.pc = pc;
  { const uint32_t did = count - left; cpu.cycle += did; if (cpu.cycle < did) ++cpu.cycleh; }
  return result;
}
#pragma GCC pop_options

} // namespace vm
