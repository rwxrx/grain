// SPDX-License-Identifier: MIT
// The terminal: keeps the characters on screen and understands the codes Linux programs send.
#pragma once
#include <stdint.h>
#include <string.h>

struct Term {
  static constexpr int COLS = 43, ROWS = 18;
  struct Cell { uint8_t ch, fg, bg; }; // colors: 0-15 the theme's, 16-31 its gradient, 32 text, 33 none, 34-38 blood
  Cell cell[ROWS][COLS]; bool dirty[ROWS][COLS];
  int x = 0, y = 0; bool cursor = true; char reply[12] = ""; // an answer to type back
  int top = 0, bottom = ROWS - 1;

  void begin() { fg = 32; bg = 33; bold = inverse = false; x = y = 0; top = 0; bottom = ROWS - 1; state = 0; cursor = true; for (int j = 0; j < ROWS; ++j) clear(j, 0, COLS); }
  void all() { memset(dirty, 1, sizeof dirty); }

  void put(char c) {
    const uint8_t u = c;
    if (state == 1) { state = 0; if (c == '[') { state = 2; n = 0; arg[0] = 0; memset(arg, 0, sizeof arg); ask = false; } else if (c == 'c') begin(); else if (c == '7') sx = x, sy = y; else if (c == '8') move(sx, sy); else if (c == '(') state = 3; return; }
    if (state == 3) { state = 0; return; }
    if (state == 2) {
      if (c >= '0' && c <= '9') { if (arg[n] < 1000) arg[n] = arg[n] * 10 + c - '0'; }
      else if (c == ';') { if (n < 7) ++n; } else if (c == '?') ask = true;
      else if (c >= 0x40) { state = 0; command(c); }
      return;
    }
    if (c == 27) state = 1;
    else if (c == '\n') { mark(); if (y == bottom) scroll(top, bottom, 1); else if (y < ROWS - 1) ++y; mark(); }
    else if (c == '\r') { mark(); x = 0; mark(); }
    else if (c == '\b') { mark(); if (x) --x; mark(); }
    else if (c == '\t') move((x | 7) + 1, y);
    else if (u >= 32) {
      // Blocks and drops, which are three bytes long. 129-135 are a character filled that many eighths from the
      // bottom, 137-143 from the top, 144 a small drop and 145 a big one. Other long characters show as '?'.
      if (u == 0xE2) { wide = 1; return; }
      if (wide == 1) { wide = u == 0x96 ? 2 : u == 0x97 ? 3 : 0; if (wide) return; c = '?'; }
      else if (wide) { const int k = wide == 2 && u > 0x80 && u < 0x88 ? u & 7 : 0; const bool up = k && inverse && bg == 33;
        const uint8_t g = up ? 144 - k : k ? 128 + k : wide == 2 && u == 0xAA ? 144 : wide == 3 && u == 0x8F ? 145 : '?'; wide = 0; glyph(g, up); return; }
      else if ((u & 0xC0) == 0x80) return; // the rest of a character we do not have
      glyph((uint8_t)c < 127 ? c : '?', false);
    }
  }

private:
  int wide = 0; // how far into a three-byte character we are
  void glyph(uint8_t g, bool up) {
    if (x >= COLS) { x = 0; if (y == bottom) scroll(top, bottom, 1); else if (y < ROWS - 1) ++y; }
    uint8_t f = fg, b = bg; if (bold && f < 8) f += 8; if (inverse && !up) { const uint8_t t = f; f = b == 33 ? 0 : b; b = t; }
    cell[y][x] = {g, f, b}; dirty[y][x] = true; ++x; mark();
  }
  uint8_t fg = 32, bg = 33; bool bold = false, inverse = false, ask = false; int state = 0, n = 0, arg[8], sx = 0, sy = 0;
  void mark() { dirty[y][x < COLS ? x : COLS - 1] = true; }
  void move(int nx, int ny) { mark(); x = nx < 0 ? 0 : nx >= COLS ? COLS - 1 : nx; y = ny < 0 ? 0 : ny >= ROWS ? ROWS - 1 : ny; mark(); }
  void clear(int row, int from, int to) { for (int i = from; i < to; ++i) { cell[row][i] = {' ', 32, 33}; dirty[row][i] = true; } }
  void scroll(int a, int b, int by) { // up if by is positive
    const int count = b - a + 1; int m = by < 0 ? -by : by; if (m > count) m = count;
    if (by > 0) { memmove(cell[a], cell[a + m], sizeof cell[0] * (count - m)); for (int i = b - m + 1; i <= b; ++i) clear(i, 0, COLS); }
    else { memmove(cell[a + m], cell[a], sizeof cell[0] * (count - m)); for (int i = a; i < a + m; ++i) clear(i, 0, COLS); }
    memset(dirty[a], 1, sizeof dirty[0] * count);
  }
  void command(char c) {
    const int v = arg[0], one = v ? v : 1;
    switch (c) {
      case 'H': case 'f': move((arg[1] ? arg[1] : 1) - 1, one - 1); break;
      case 'A': move(x, y - one); break; case 'B': move(x, y + one); break; case 'C': move(x + one, y); break; case 'D': move(x - one, y); break;
      case 'G': move(one - 1, y); break; case 'd': move(x, one - 1); break;
      case 'J': if (v == 0) { clear(y, x < COLS ? x : COLS, COLS); for (int j = y + 1; j < ROWS; ++j) clear(j, 0, COLS); } else if (v == 1) { for (int j = 0; j < y; ++j) clear(j, 0, COLS); clear(y, 0, x < COLS ? x + 1 : COLS); } else for (int j = 0; j < ROWS; ++j) clear(j, 0, COLS); break;
      case 'K': clear(y, v == 0 ? (x < COLS ? x : COLS) : 0, v == 1 ? (x < COLS ? x + 1 : COLS) : COLS); break;
      case 'L': if (y >= top && y <= bottom) scroll(y, bottom, -one); break; case 'M': if (y >= top && y <= bottom) scroll(y, bottom, one); break;
      case 'S': scroll(top, bottom, one); break; case 'T': scroll(top, bottom, -one); break;
      case 'P': case '@': { const int k = one > COLS - x ? COLS - x : one; if (k <= 0) break;
        if (c == 'P') { memmove(&cell[y][x], &cell[y][x + k], (COLS - x - k) * sizeof(Cell)); clear(y, COLS - k, COLS); }
        else { memmove(&cell[y][x + k], &cell[y][x], (COLS - x - k) * sizeof(Cell)); clear(y, x, x + k); }
        memset(dirty[y], 1, COLS); break; }
      case 'r': top = one - 1; bottom = (arg[1] ? arg[1] : ROWS) - 1; if (top >= ROWS || bottom >= ROWS || top >= bottom) top = 0, bottom = ROWS - 1; move(0, 0); break;
      case 's': sx = x; sy = y; break; case 'u': move(sx, sy); break;
      case 'h': case 'l': if (ask && v == 25) { cursor = c == 'h'; mark(); } break;
      case 'n': if (v == 6) { char *o = reply; *o++ = 27; *o++ = '['; const int a = y + 1, b = (x < COLS ? x : COLS - 1) + 1; if (a > 9) *o++ = '0' + a / 10; *o++ = '0' + a % 10; *o++ = ';'; if (b > 9) *o++ = '0' + b / 10; *o++ = '0' + b % 10; *o++ = 'R'; *o = 0; } break;
      case 'm': for (int i = 0; i <= n; ++i) { const int a = arg[i];
        if (a == 0) fg = 32, bg = 33, bold = inverse = false; else if (a == 1) bold = true; else if (a == 22) bold = false; else if (a == 7) inverse = true; else if (a == 27) inverse = false;
        else if (a >= 30 && a <= 37) fg = a - 30; else if (a == 39) fg = 32; else if (a >= 40 && a <= 47) bg = a - 40; else if (a == 49) bg = 33;
        else if (a >= 90 && a <= 97) fg = a - 82; else if (a >= 100 && a <= 107) bg = a - 92;
        else if ((a == 38 || a == 48) && arg[i + 1 < 8 ? i + 1 : 7] == 5 && i + 2 <= n) { const int v = arg[i + 2]; const uint8_t q = v < 32 ? v : v >= 52 && v <= 196 && (v - 52) % 36 == 0 ? 34 + (v - 52) / 36 : 7; if (a == 38) fg = q; else bg = q; i += 2; } } break;
    }
  }
};
