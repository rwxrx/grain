// SPDX-License-Identifier: MIT
// What programs inside Linux can ask of the board. They write the address of a request, four words, to
// 0x10002000: what to do, an address, a number, and room for the answer (-1 if it did not work).
// Files are those in one folder of the card, /linux/home, by name only: nothing else can be reached.
#pragma once
#include "vm.h"

namespace home {
enum { LIST = 1, OPEN, CREATE, READ, WRITE, CLOSE, REMOVE, LED, TEMPERATURE, BUTTON, THEME, BRIGHTNESS, STATS };
constexpr int NAME = 64, PIECE = 512;

// Supplied by whoever uses this. One file is open at a time. A file being made takes its name when it is
// closed, so that losing power halfway leaves the old one.
int list(int index, char *name); // the size of a file and its name
int open(const char *name);      // its size
int create(const char *name);
int read(uint8_t *to, int count);
int write(const uint8_t *from, int count);
int close();
int remove(const char *name);
int led(uint32_t color);
int temperature();               // in tenths of a degree
int button(int use);             // what the button does until the next prompt: 0 opens the menu, 1 menu, 2 show, 3 game, 4 editor, 5 any program
int theme(int n);                // -1 only asks which it is
int brightness(int n);           // 10 to 255; -1 only asks
constexpr int COUNTS = 8;
void stats(uint32_t *to);        // ms, millions of instructions, tenths of a mips, card reads, writes, ms and errors, free bytes

// A plain name that every computer accepts, so not a way out of the folder either
inline bool allowed(const char *s) {
  const size_t n = strlen(s); if (!n || n >= NAME || s[n - 1] == '.' || s[n - 1] == ' ' || s[0] == ' ') return false;
  for (; *s; ++s) if (*s < 32 || *s > 126 || strchr("\\/:*?\"<>|", *s)) return false;
  return true;
}

inline void serve(vm::Machine &m, uint32_t at) {
  if (at > vm::RAM - 16 || at & 3) return;
  auto part = [&](int i) { uint32_t v = 0; for (int k = 0; k < 4; ++k) v |= (uint32_t)m.peek(at + i * 4 + k) << 8 * k; return v; };
  const uint32_t what = part(0), where = part(1) - vm::BASE; const int n = (int)part(2); int result = -1;
  static uint8_t piece[PIECE] __attribute__((aligned(4))); char name[NAME] = "";
  const bool there = where < vm::RAM - NAME;
  if (there && (what == OPEN || what == CREATE || what == REMOVE)) { int i = 0; while (i < NAME - 1 && (name[i] = m.peek(where + i))) ++i; if (i == NAME - 1) name[0] = 0; }
  if (what == LIST && there) { result = list(n, name); if (result >= 0) for (int i = 0; i < NAME; ++i) m.poke(where + i, name[i]); }
  else if (what == OPEN && allowed(name)) result = open(name);
  else if (what == CREATE && allowed(name)) result = create(name);
  else if (what == REMOVE && allowed(name)) result = remove(name);
  else if ((what == READ || what == WRITE) && n >= 0 && where < vm::RAM && (uint32_t)n <= vm::RAM - where) {
    for (result = 0; result < n;) {
      const int k = n - result < PIECE ? n - result : PIECE; int did;
      if (what == READ) { did = read(piece, k); for (int i = 0; i < did; ++i) m.poke(where + result + i, piece[i]); }
      else { for (int i = 0; i < k; ++i) piece[i] = m.peek(where + result + i); did = write(piece, k); }
      if (did < 0) { result = -1; break; }
      result += did; if (did < k) break;
    }
  }
  else if (what == CLOSE) result = close();
  else if (what == LED) result = led(n);
  else if (what == TEMPERATURE) result = temperature();
  else if (what == BUTTON && n >= 0 && n <= 5) result = button(n);
  else if (what == THEME) result = theme(n);
  else if (what == BRIGHTNESS && n <= 255) result = brightness(n);
  else if (what == STATS && there) { uint32_t v[COUNTS]; stats(v); for (int i = 0; i < COUNTS * 4; ++i) m.poke(where + i, v[i / 4] >> i % 4 * 8); result = 0; }
  for (int k = 0; k < 4; ++k) m.poke(at + 12 + k, (uint32_t)result >> 8 * k);
}
} // namespace home
