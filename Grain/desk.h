// SPDX-License-Identifier: MIT
// The desktop: wallpaper, bar, tiled windows with rounded gradient borders, and themes. It keeps no
// copy of the picture; any rectangle can be drawn again from scratch into a small buffer.
#pragma once
#include "font.h"
#include "term.h"
#include "wallpaper.h"

struct Theme {
  const char *name; uint32_t bg, fg, ansi[16], from, to; // the accent gradient
  uint32_t sky, dusk, moon, far, near, water;
};
static const Theme THEMES[] = {
  {"tokyo night", 0x1a1b26, 0xc0caf5, {0x15161e, 0xf7768e, 0x9ece6a, 0xe0af68, 0x7aa2f7, 0xbb9af7, 0x7dcfff, 0xa9b1d6, 0x565f89, 0xff8fa3, 0xb9f27c, 0xffc777, 0x89b4ff, 0xc9a9ff, 0x9de0ff, 0xffffff}, 0x7aa2f7, 0xf7768e, 0x16161e, 0xbb6a9a, 0xffd9a0, 0x6a4a80, 0x12121c, 0xe08a9a},
  {"catppuccin", 0x1e1e2e, 0xcdd6f4, {0x181825, 0xf38ba8, 0xa6e3a1, 0xf9e2af, 0x89b4fa, 0xcba6f7, 0x94e2d5, 0xbac2de, 0x6c7086, 0xf5a0b8, 0xb8f0b4, 0xfff0c0, 0xa0c4ff, 0xdcc0ff, 0xaef0e4, 0xffffff}, 0xcba6f7, 0x94e2d5, 0x181825, 0x8a7ab8, 0xf5e0dc, 0x585b8a, 0x11111b, 0xb4befe},
  {"gruvbox", 0x282828, 0xebdbb2, {0x1d2021, 0xfb4934, 0xb8bb26, 0xfabd2f, 0x83a598, 0xd3869b, 0x8ec07c, 0xd5c4a1, 0x7c6f64, 0xff6a50, 0xd0d440, 0xffd050, 0x9cc4b4, 0xe8a0b4, 0xa8d898, 0xfbf1c7}, 0xfabd2f, 0xfb4934, 0x1d2021, 0xc86428, 0xfbf1c7, 0x7c5a3c, 0x141414, 0xfabd2f},
  {"nord", 0x2e3440, 0xd8dee9, {0x272c36, 0xbf616a, 0xa3be8c, 0xebcb8b, 0x81a1c1, 0xb48ead, 0x88c0d0, 0xe5e9f0, 0x616e88, 0xd07a82, 0xb8d4a0, 0xffe0a0, 0x9cbcdc, 0xcca8c6, 0xa0d8e8, 0xffffff}, 0x88c0d0, 0xb48ead, 0x232831, 0x6a8caa, 0xeceff4, 0x4c6078, 0x1a1e26, 0x8fbcbb},
  {"rice paddy", 0x101a16, 0xd4e6d0, {0x0c1210, 0xe67e80, 0xa7c080, 0xdbbc7f, 0x7fbbb3, 0xd699b6, 0x83c092, 0xd3c6aa, 0x5c7468, 0xf09a9c, 0xc4e09a, 0xf0d498, 0x98d4cc, 0xecb4d0, 0x9cdcac, 0xfffbef}, 0xc4e09a, 0x3fb8a0, 0x0a1614, 0x5a9a78, 0xf8f0c8, 0x2f6652, 0x07100d, 0xb8e8a0},
};
constexpr int THEME_COUNT = sizeof THEMES / sizeof *THEMES;

#pragma GCC push_options
#pragma GCC optimize("O2") // drawing is worth the room
class Desk {
public:
  static constexpr int W = 320, H = 172;
  struct Box { int x, y, w, h; };
  static constexpr Box BAR = {4, 3, 312, 13}, TERM = {4, 19, 266, 150}, MAP = {274, 19, 42, 74}, GRAPH = {274, 97, 42, 72};
  static constexpr int TX = TERM.x + 4, TY = TERM.y + 3;
  Term term;
  uint8_t map[2048];  // how recently each part of memory was used
  uint8_t speed[34];  // the graph, 0 to 60
  char left[24] = "", middle[12] = "", right[28] = ""; int light = 0; // 1 the card is being read, 2 written
  bool blink = true;

  void theme(int n) {
    t = &THEMES[n];
    for (int i = 0; i < 256; ++i) {
      uint32_t c;
      if (i < 80) c = mix(t->sky, t->dusk, i * i / 25); else if (i < 128) c = mix(mix(t->sky, t->dusk, 90), t->moon, (i - 80) * 256 / 47);
      else if (i < 176) c = mix(mix(t->far, t->near, (i - 128) / 16 * 88), t->dusk, 40 - (i & 15) * 2);
      else if (i < 240) c = mix(mix(t->near, t->far, 40), t->near, (i - 176) * 5); else if (i < 254) c = mix(t->water, t->near, (i - 240) * 14); else c = mix(t->sky, 0xffffff, i == 255 ? 220 : 120);
      wall[i] = c; glass[i] = mix(c, t->bg, 212);
    }
    for (int i = 0; i < 16; ++i) color[i] = t->ansi[i], color[16 + i] = mix(mix(t->bg, t->to, 110), i < 8 ? t->to : t->from, 0), color[16 + i] = i < 8 ? mix(mix(t->bg, t->to, 90), t->to, i * 32) : mix(t->to, t->from, (i - 7) * 32);
    color[32] = t->fg; color[33] = t->bg;
    static const uint32_t BLOOD[5] = {0x4a0410, 0x7c0818, 0xa80c20, 0xd81430, 0xff3048}; for (int i = 0; i < 5; ++i) color[34 + i] = BLOOD[i];
  }
  const Theme &now() const { return *t; }

  // Draws one part of the screen into `out`, row by row.
  void draw(int x0, int y0, int w, int h, uint16_t *out) const {
    uint8_t shade[W]; for (int y = y0; y < y0 + h; ++y) { wallRow(y, x0, x0 + w, shade); for (int x = x0; x < x0 + w; ++x) *out++ = pack(pixel(x, y, shade[x]), x, y); }
  }
  // One stretch of a terminal line, 8 rows high, into `out`.
  void drawText(int row, int from, int to, uint16_t *out) const {
    const int w = (to - from) * 6; uint8_t shade[8][W]; for (int j = 0; j < 8; ++j) wallRow(TY + row * 8 + j, TX + from * 6, TX + to * 6, shade[j]);
    for (int c = from; c < to; ++c) {
      const Term::Cell &e = term.cell[row][c]; const bool here = term.cursor && blink && row == term.y && c == term.x;
      static const uint8_t DROP[2][5] = {{0, 0x18, 0x3C, 0x18, 0}, {0x30, 0x7C, 0x7F, 0x7C, 0x30}}; const bool block = e.ch > 128 && e.ch < 144;
      const uint8_t *g = e.ch == 144 || e.ch == 145 ? DROP[e.ch - 144] : FONT[(e.ch < 32 || e.ch > 126 ? 32 : e.ch) - 32], full = e.ch < 136 ? 0xFF00 >> (e.ch & 7) : (1 << (e.ch & 7)) - 1; uint32_t f = color[e.fg < 39 ? e.fg : 32]; if (here) f = t->bg;
      for (int j = 0; j < 8; ++j) { const int y = TY + row * 8 + j; uint16_t *o = out + j * w + (c - from) * 6; const uint8_t *wp = shade[j] + TX + c * 6;
        for (int i = 0; i < 6; ++i) { const uint32_t p = (block ? e.ch > 136 && (i == 0 || i == 5) ? full >> 1 : full : i < 5 ? g[i] : 0) >> j & 1 ? f : here ? t->from : e.bg == 33 ? glass[wp[i]] : color[e.bg]; o[i] = pack(p, TX + c * 6 + i, y); } }
    }
  }

private:
  const Theme *t = THEMES; uint32_t wall[256], glass[256], color[39];
  static uint32_t mix(uint32_t a, uint32_t b, int f) { // f from 0 to 256
    if (f < 0) f = 0; if (f > 256) f = 256;
    const uint32_t rb = ((a & 0xff00ff) * (256 - f) + (b & 0xff00ff) * f) >> 8 & 0xff00ff, g = ((a & 0xff00) * (256 - f) + (b & 0xff00) * f) >> 8 & 0xff00; return rb | g;
  }
  static uint16_t pack(uint32_t c, int x, int y) { // in the screen's byte order, with a fine pattern to hide the steps between shades
    static const uint8_t D[4][4] = {{0, 4, 1, 5}, {6, 2, 7, 3}, {1, 5, 0, 4}, {7, 3, 6, 2}}; const int d = D[y & 3][x & 3];
    int r = (c >> 16) + d, g = (c >> 8 & 255) + (d >> 1), b = (c & 255) + d; if (r > 255) r = 255; if (g > 255) g = 255; if (b > 255) b = 255;
    return (uint16_t)((g & 0x1C) << 11 | (b & 0xF8) << 5 | (r & 0xF8) | g >> 5);
  }
  // 0 outside, 1 on the border, 2 inside
  static int part(const Box &b, int x, int y, int radius) {
    const int px = x - b.x, py = y - b.y; if (px < 0 || py < 0 || px >= b.w || py >= b.h) return 0;
    int dx = px < radius ? radius - px : px >= b.w - radius ? px - (b.w - 1 - radius) : 0, dy = py < radius ? radius - py : py >= b.h - radius ? py - (b.h - 1 - radius) : 0;
    if (dx && dy) { const int d = dx * dx + dy * dy, r = radius * radius + radius / 2; return d > r ? 0 : d > r - 2 * radius ? 1 : 2; }
    return px == 0 || py == 0 || px == b.w - 1 || py == b.h - 1 ? 1 : 2;
  }
  uint32_t edge(const Box &b, int x, int y, bool active) const { const int f = (x - b.x + y - b.y) * 256 / (b.w + b.h); return active ? mix(t->from, t->to, f) : mix(t->bg, t->fg, 60); }
  static bool letter(const char *s, int x, int y) { if (x < 0 || y < 0 || y > 7) return false; const int i = x / 6, k = x % 6; for (int j = 0; j <= i; ++j) if (!s[j]) return false; return k < 5 && s[i] >= 32 && s[i] < 127 && FONT[s[i] - 32][k] >> y & 1; }

  uint32_t pixel(int x, int y, uint8_t w) const { // w: the wallpaper there
    int k;
    if ((k = part(BAR, x, y, 5))) {
      const int ty = y - BAR.y - 3; const uint32_t back = k == 1 ? mix(glass[w], t->fg, 36) : glass[w];
      if (x < 21) { const int dx = (x - 13) * 2, dy = (y - 9) * 3; const int g = dx + dy, q = dx - dy; if (g * g / 3 + q * q < 44) return mix(t->from, t->to, (y - 5) * 28); } // a grain of rice
      if (letter(left, x - 23, ty)) return t->fg;
      int n = strlen(middle) * 6; if (letter(middle, x - (160 - n / 2), ty)) return t->fg;
      n = strlen(right) * 6; if (letter(right, x - (BAR.x + BAR.w - 21 - n), ty)) return mix(t->fg, t->bg, 60);
      for (int i = 0; i < 2; ++i) { const int cx = x - (BAR.x + BAR.w - 15 + i * 7), cy = y - 9; if (cx * cx + cy * cy <= 5) return light & (1 << i) ? (i ? t->ansi[1] : t->ansi[2]) : mix(t->bg, t->fg, 50); }
      return back;
    }
    if ((k = part(TERM, x, y, 6))) return k == 1 ? edge(TERM, x, y, true) : glass[w];
    if ((k = part(MAP, x, y, 6))) {
      if (k == 1) return edge(MAP, x, y, false);
      const int mx = x - MAP.x - 5, my = y - MAP.y - 5; if (mx < 0 || my < 0 || mx >= 32 || my >= 64) return glass[w];
      const uint8_t m = map[my * 32 + mx]; return !m ? mix(glass[w], t->fg, 12) : m < 60 ? mix(t->bg, t->to, 50 + m) : mix(t->to, t->from, (m - 60) * 256 / 195);
    }
    if ((k = part(GRAPH, x, y, 6))) {
      if (k == 1) return edge(GRAPH, x, y, false);
      const int gx = x - GRAPH.x - 4, up = GRAPH.y + GRAPH.h - 5 - y; if (gx < 0 || gx >= 34 || up < 0) return glass[w];
      const int v = speed[gx]; return up == v && v ? t->from : up < v ? mix(glass[w], mix(t->to, t->from, up * 4), 60 + up * 2) : glass[w];
    }
    return wall[w];
  }
};
#pragma GCC pop_options
