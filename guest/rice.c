// SPDX-License-Identifier: MIT
// Everything pretty that runs inside Linux, in one small program with no libraries. It is also the
// first program Linux starts (/init). What it does depends on the name it is started by.
typedef unsigned char u8; typedef unsigned int u32; typedef int i32; typedef unsigned long long u64; typedef long long i64;
#define COLS 43
#define ROWS 18

static long sys(long n, long a, long b, long c, long d, long e) {
  register long a0 asm("a0") = a, a1 asm("a1") = b, a2 asm("a2") = c, a3 asm("a3") = d, a4 asm("a4") = e, a7 asm("a7") = n;
  asm volatile("ecall" : "+r"(a0) : "r"(a1), "r"(a2), "r"(a3), "r"(a4), "r"(a7) : "memory");
  return a0;
}
static long sys6(long n, long a, long b, long c, long d, long e, long f) {
  register long a0 asm("a0") = a, a1 asm("a1") = b, a2 asm("a2") = c, a3 asm("a3") = d, a4 asm("a4") = e, a5 asm("a5") = f, a7 asm("a7") = n;
  asm volatile("ecall" : "+r"(a0) : "r"(a1), "r"(a2), "r"(a3), "r"(a4), "r"(a5), "r"(a7) : "memory");
  return a0;
}
enum { GETCWD = 17, DUP3 = 24, IOCTL = 29, MOUNT = 40, CHDIR = 49, OPENAT = 56, CLOSE = 57, GETDENTS = 61, READ = 63, WRITE = 64, EXIT = 93, REBOOT = 142, SETSID = 157, UNAME = 160, SETHOST = 161, SYSINFO = 179, EXECVE = 221, MMAP = 222, WAIT4 = 260, CLOCK64 = 403, SLEEP64 = 407, POLL64 = 414 };

// Starts another program. There is no memory protection, so the child borrows our memory until it execs.
long spawn(const char *path, char *const *argv, char *const *envp);
asm("spawn: mv t0,a0; mv t1,a1; mv t2,a2; li a0,0x4111; li a1,0; li a2,0; li a3,0; li a4,0; li a7,220; ecall\n"
    " bnez a0,1f; mv a0,t0; mv a1,t1; mv a2,t2; li a7,221; ecall; li a0,127; li a7,93; ecall\n1: ret\n");
asm(".section .text.start,\"ax\"; .globl _start; _start: mv a0,sp; andi sp,sp,-16; call begin; 1: j 1b; .text");

void *memset(void *d, int v, unsigned n) { u8 *p = d; while (n--) *p++ = v; return d; }
void *memcpy(void *d, const void *s, unsigned n) { u8 *p = d; const u8 *q = s; while (n--) *p++ = *q++; return d; }
static int same(const char *a, const char *b) { while (*a && *a == *b) ++a, ++b; return *a == *b; }

static char out[4096]; static int used;
static void flush(void) { int o = 0; while (o < used) { long n = sys(WRITE, 1, (long)(out + o), used - o, 0, 0); if (n <= 0) break; o += n; } used = 0; }
// A show writes straight to the serial port's register, since nothing here stops a program from
// doing so. Linux would pass the text on in small timed batches.
static void rush(void) { for (int i = 0; i < used; ++i) *(volatile u8 *)0x10000000 = out[i]; used = 0; }
static void ch(char c) { if (used == sizeof out) flush(); out[used++] = c; }
static void put(const char *s) { while (*s) ch(*s++); }
static void num(u32 v, int width) { char b[12]; int n = 0; do b[n++] = '0' + v % 10; while (v /= 10); while (width > n) ch(' '), --width; while (n) ch(b[--n]); }
static void at(int x, int y) { put("\33["); num(y + 1, 0); ch(';'); num(x + 1, 0); ch('H'); }
static void ink(int c) { put("\33["); if (c < 16) num(c < 8 ? 30 + c : 82 + c, 0); else { put("38;5;"); num(c, 0); } ch('m'); } // 16 to 31: the theme's gradient

static u64 now(void) { i64 t[2]; sys(CLOCK64, 1, (long)t, 0, 0, 0); return (u64)t[0] * 1000 + (u32)t[1] / 1000000; }
static u32 seed = 1;
static u32 rnd(void) { seed ^= seed << 13; seed ^= seed >> 17; seed ^= seed << 5; return seed; }

// Waits, and says whether a key was pressed. Any key leaves a show.
static int key(int ms) {
  struct { int fd; short want, got; } p = {0, 1, 0}; i64 t[2] = {ms / 1000, (i64)(ms % 1000) * 1000000};
  if (sys(POLL64, (long)&p, 1, (long)t, 0, 8) > 0) { char c[16]; sys(READ, 0, (long)c, sizeof c, 0, 0); return 1; }
  return 0;
}
static u32 tty[15];
static void begin_show(void) {
  sys(IOCTL, 0, 0x5401, (long)tty, 0, 0); u32 raw[15]; memcpy(raw, tty, sizeof raw);
  raw[3] &= ~(2u | 8u); // no line editing, no echo; Ctrl-C still works
  sys(IOCTL, 0, 0x5402, (long)raw, 0, 0); put("\33[?25l\33[2J"); flush(); sys(IOCTL, 0, 0x5409, 1, 0, 0); seed = (u32)now() | 1;
}
static void end_show(void) { sys(IOCTL, 0, 0x5402, (long)tty, 0, 0); put("\33[0m\33[2J\33[H\33[?25h"); flush(); }

// Only what changed is sent, so a show is as fast as it can be.
static u8 was[ROWS][COLS][2], want[ROWS][COLS][2];
static void show(void) {
  int cx = -1, cy = -1, col = -1;
  for (int y = 0; y < ROWS; ++y) for (int x = 0; x < COLS - (y == ROWS - 1); ++x) {
    u8 *w = want[y][x], *o = was[y][x]; if (!w[0]) w[0] = ' ';
    if (w[0] == o[0] && (w[1] == o[1] || w[0] == ' ')) continue;
    if (cx != x || cy != y) at(x, y);
    if (w[1] != col && w[0] != ' ') ink(col = w[1]);
    ch(w[0]); o[0] = w[0]; o[1] = w[1]; cx = x + 1; cy = y;
  }
  rush();
}

// Sine, 1024 steps a turn, 14 bits. From the first two terms of its series.
static i32 sine(i32 a) {
  a &= 1023; i32 s = 1; if (a >= 512) a -= 512, s = -1; if (a > 256) a = 512 - a;
  i32 x = a * 64, x2 = x * x >> 14; // 0 to 1
  i32 r = 25736 - (x2 * (10579 - (x2 * 1227 >> 14)) >> 14); return s * (x * r >> 14);
}

#define M(a, b) (((a) >> 1) * ((b) >> 1) >> 12) // multiplies two numbers with 14 bits after the point
static void donut(void) { // after Andy Sloane's donut.c; for one slice of the ring, everything is a sum of sin and cos
  static u8 depth[ROWS][COLS]; i32 A = 0, B = 0; begin_show();
  do {
    memset(want, 0, sizeof want); memset(depth, 0, sizeof depth);
    i32 sA = sine(A), cA = sine(A + 256), sB = sine(B), cB = sine(B + 256), sp[80], cp[80];
    for (int i = 0; i < 80; ++i) sp[i] = sine(i * 64 / 5), cp[i] = sine(i * 64 / 5 + 256);
    for (int j = 0; j < 1024; j += 36) { i32 ct = sine(j + 256), st = sine(j), h = ct + 32768; // the ring's radius is 2
      i32 x1 = M(h, cB), x2 = -M(M(h, cA), sB), x3 = M(M(st, sA), sB), y1 = M(h, sB), y2 = M(M(h, cA), cB), y3 = -M(M(st, sA), cB), z2 = M(h, sA), z3 = M(st, cA) + 81920;
      i32 l1 = -M(ct, sB), l2 = -M(M(ct, cA), cB) - M(ct, sA), l3 = M(M(st, sA), cB) - M(st, cA);
      for (int i = 0; i < 80; ++i) { i32 s = sp[i], c = cp[i], D = (1 << 28) / ((z2 * s >> 14) + z3);
        int x = COLS / 2 + (((((x1 * c + x2 * s) >> 14) + x3) >> 2) * (D >> 4) * 20 >> 22), y = ROWS / 2 + (((((y1 * c + y2 * s) >> 14) + y3) >> 2) * (D >> 4) * 15 >> 22), d = D >> 6;
        if ((u32)x >= COLS || (u32)y >= ROWS || d <= depth[y][x]) continue;
        int l = (((l1 * c + l2 * s) >> 14) + l3) * 8 >> 14; if (l < 0) l = 0; if (l > 11) l = 11;
        depth[y][x] = d; want[y][x][0] = ".,-~:;=!*#$@"[l]; want[y][x][1] = 17 + (l * 5 >> 2);
      } }
    show(); A += 28; B += 12;
  } while (!key(1));
  end_show();
}

static void rain(void) {
  static signed char head[COLS], size[COLS], wait[COLS]; begin_show();
  for (int x = 0; x < COLS; ++x) { head[x] = -(int)(rnd() % ROWS); size[x] = 4 + rnd() % 10; wait[x] = rnd() % 3; }
  do {
    for (int x = 0; x < COLS; ++x) {
      if (wait[x]-- > 0) continue;
      wait[x] = x * 7 % 3; int h = ++head[x];
      for (int k = 0; k < 4; ++k) { static const u8 shade[4] = {15, 29, 24, 19}; int y = h - k * size[x] / 4; if (y >= 0 && y < ROWS) { if (!k) want[y][x][0] = 33 + rnd() % 93; want[y][x][1] = shade[k]; } }
      int e = h - size[x]; if (e >= 0 && e < ROWS) want[e][x][0] = ' ';
      if (e >= ROWS) { head[x] = -(int)(rnd() % 6); size[x] = 4 + rnd() % 10; }
    }
    show();
  } while (!key(40));
  end_show();
}

static void life(void) {
  static u8 a[ROWS][COLS], b[ROWS][COLS]; int still = 999; begin_show();
  do {
    if (still > 200) { still = 0; for (int y = 0; y < ROWS; ++y) for (int x = 0; x < COLS; ++x) a[y][x] = rnd() % 3 == 0; }
    for (int y = 0; y < ROWS; ++y) for (int x = 0; x < COLS; ++x) {
      int n = 0; for (int dy = -1; dy <= 1; ++dy) for (int dx = -1; dx <= 1; ++dx) if (dx | dy) n += a[(y + dy + ROWS) % ROWS][(x + dx + COLS) % COLS] != 0;
      int age = a[y][x]; b[y][x] = age ? (n == 2 || n == 3 ? (age < 14 ? age + 1 : 14) : 0) : n == 3;
      want[y][x][0] = b[y][x] ? (b[y][x] == 1 ? 'o' : 'O') : ' '; want[y][x][1] = 31 - b[y][x];
    }
    memcpy(a, b, sizeof a); ++still; show();
  } while (!key(80));
  end_show();
}

// This one is written in Blood (blood/liquid/liquid.blood), down to the text it sends to the terminal.
u32 liquid_frame(i32 *s, u32 sn, u8 *was, u32 wn, u8 *to, u32 tn, u32 luck);
void __blood_trap_bounds_check_id(void) { end_show(); put("blood: out of bounds\n"); flush(); for (;;) sys(EXIT, 1, 0, 0, 0, 0); }
void __blood_trap_assertion_failed_id(void) { __blood_trap_bounds_check_id(); }
static void blood(void) {
  static i32 s[288]; begin_show(); memset(was, 0, sizeof was);
  for (int y = 0; y < ROWS; ++y) for (int x = 0; x < COLS; ++x) was[y][x][0] = ' ';
  do { used = liquid_frame(s, 288, was[0][0], sizeof was, (u8 *)out, sizeof out, seed); rush(); } while (!key(40));
  end_show();
}

// ---- the card's folder, and the board itself: see Grain/home.h ----
enum { LIST = 1, OPEN, CREATE, GET, PUT, DONE, REMOVE, LED, TEMPERATURE };
static int board(int what, const void *p, int n) {
  static volatile struct { u32 what; const void *p; int n, result; } r; r.what = what; r.p = p; r.n = n; r.result = -1;
  asm volatile("" ::: "memory"); *(volatile u32 *)0x10002000 = (u32)&r; asm volatile("" ::: "memory"); return r.result;
}
static char piece[2048];
static int len(const char *s) { int n = 0; while (s[n]) ++n; return n; }
static const char *base(const char *s) { const char *b = s; for (; *s; ++s) if (*s == '/') b = s + 1; return b; }

// Copies a file to the card. Says whether it worked; a folder does not.
static int save_file(const char *path) {
  const long f = sys(OPENAT, -100, (long)path, 0, 0, 0); if (f < 0) return 0;
  long n = sys(READ, f, (long)piece, sizeof piece, 0, 0); int ok = n >= 0 && board(CREATE, base(path), 0) == 0;
  while (ok && n > 0) { ok = board(PUT, piece, n) == n; n = sys(READ, f, (long)piece, sizeof piece, 0, 0); }
  sys(CLOSE, f, 0, 0, 0, 0); return ok && n == 0 && board(DONE, 0, 0) == 0;
}
static int load_file(const char *name) { // into /root
  char path[72] = "/root/"; memcpy(path + 6, name, len(name) + 1);
  if (board(OPEN, name, 0) < 0) return 0;
  int n = board(GET, piece, sizeof piece); const int program = n > 3 && ((piece[0] == '#' && piece[1] == '!') || (piece[0] == 'b' && piece[1] == 'F' && piece[2] == 'L'));
  const long f = sys(OPENAT, -100, (long)path, 01101, program ? 0755 : 0644, 0); if (f < 0) { board(DONE, 0, 0); return 0; }
  int ok = 1; while (n > 0 && ok) { ok = sys(WRITE, f, (long)piece, n, 0, 0) == n; n = board(GET, piece, sizeof piece); }
  sys(CLOSE, f, 0, 0, 0, 0); board(DONE, 0, 0); return ok && n == 0;
}
static void load_all(void) {
  static char name[64]; int files = 0, size;
  for (int i = 0; i < 100 && (size = board(LIST, name, i)) >= 0; ++i) if (size <= 1 << 20) files += load_file(name);
  if (files) { put("  "); ink(8); num(files, 0); put(files > 1 ? " files" : " file"); put(" from the card\33[0m\n\n"); flush(); }
}
static int save(int n, char **files) {
  int saved = 0, bad = 0;
  if (n) for (int i = 0; i < n; ++i) { if (save_file(files[i])) ++saved; else { put("could not save "); put(files[i]); ch('\n'); ++bad; } }
  else {
    static u8 d[2048]; const long f = sys(OPENAT, -100, (long)"/root", 0200000, 0, 0); long got; sys(CHDIR, (long)"/root", 0, 0, 0, 0);
    while (f >= 0 && (got = sys(GETDENTS, f, (long)d, sizeof d, 0, 0)) > 0) for (long o = 0; o < got; o += d[o + 16] | d[o + 17] << 8) {
      const char *name = (char *)d + o + 19; if (d[o + 18] != 8 || same(name, ".hush_history")) continue; // plain files only
      if (save_file(name)) ++saved; else { put("could not save "); put(name); ch('\n'); ++bad; } }
  }
  num(saved, 0); put(saved == 1 ? " file" : " files"); put(" on the card\n"); flush(); return bad != 0;
}
static int card(int n, char **a) {
  if (n == 2 && same(a[0], "rm")) { if (board(REMOVE, a[1], 0) == 0) return 0; put("no such file on the card\n"); flush(); return 1; }
  static char name[64]; int size, i = 0; for (; (size = board(LIST, name, i)) >= 0; ++i) { num(size, 8); put("  "); put(name); ch('\n'); }
  if (!i) put("Nothing yet. `save` puts the files\nin /root here.\n");
  flush(); return 0;
}
static int light(int n, char **a) {
  static const struct { const char *name; u32 color; } known[] = {{"red", 0x400000}, {"green", 0x004000}, {"blue", 0x000050}, {"yellow", 0x302000}, {"purple", 0x280040}, {"white", 0x202020}, {"off", 0}};
  if (n) { for (unsigned i = 0; i < sizeof known / sizeof *known; ++i) if (same(a[0], known[i].name)) return board(LED, 0, known[i].color) != 0;
    u32 v = 0; int k = 0; for (; a[0][k]; ++k) { const char c = a[0][k] | 32; if (c >= '0' && c <= '9') v = v << 4 | (c - '0'); else if (c >= 'a' && c <= 'f') v = v << 4 | (c - 87); else break; }
    if (k == 6 && !a[0][k]) return board(LED, 0, v) != 0; }
  put("led red, green, blue, yellow, purple,\nwhite, off, or a color like 20ff00\n"); flush(); return 1;
}
static int temp(void) { const int t = board(TEMPERATURE, 0, 0); num(t / 10, 0); ch('.'); num(t % 10, 0); put(" C in the chip\n"); flush(); return 0; }

// The editor. What the keys do and how the page looks is in Blood (blood/edit/edit.blood).
#define TEXT 65536
u32 edit_key(u8 *text, u32 tn, i32 *s, u32 sn, u32 key);
void edit_draw(const u8 *text, u32 tn, i32 *s, u32 sn, u8 *page, u32 pn);
static int text_editor(const char *path) {
  static i32 s[16]; u8 *text = (u8 *)sys6(MMAP, 0, TEXT, 3, 0x22, -1, 0); const char *say = "";
  if ((u32)text > 0xfffff000u) { put("not enough memory\n"); flush(); return 1; }
  long f = sys(OPENAT, -100, (long)path, 0, 0, 0), n = 0; int used_ = 0;
  if (f >= 0) { while (used_ < TEXT && (n = sys(READ, f, (long)(text + used_), TEXT - used_, 0, 0)) > 0) used_ += n; char c; const int more = used_ == TEXT && sys(READ, f, (long)&c, 1, 0, 0) > 0; sys(CLOSE, f, 0, 0, 0, 0);
    if (n < 0 || more) { put(more ? "over 64 KB is too long to edit\n" : "that is not a file\n"); flush(); return 1; } }
  s[0] = used_; s[5] = -1; begin_show(); { u32 raw[15]; memcpy(raw, tty, sizeof raw); raw[0] &= ~0x400u; raw[3] &= ~(1u | 2u | 8u); sys(IOCTL, 0, 0x5402, (long)raw, 0, 0); } // Ctrl-S and Ctrl-C are keys here
  for (int leaving = 0;;) {
    edit_draw(text, TEXT, s, 16, want[0][0], (ROWS - 1) * COLS * 2);
    char line[COLS + 1]; int k = 0; for (const char *q = base(path); *q && k < 16; ++q) line[k++] = *q;
    if (s[4]) line[k++] = '*';
    line[k++] = ' '; { char b[8]; int i = 0; u32 v = s[10]; do b[i++] = '0' + v % 10; while (v /= 10); while (i) line[k++] = b[--i]; }
    const char *right = *say ? say : "^S save  ^X leave"; const int r = COLS - 1 - len(right); while (k < COLS) line[k++] = ' '; for (int i = 0; right[i] && r + i < COLS; ++i) line[r + i] = right[i];
    for (int x = 0; x < COLS; ++x) want[ROWS - 1][x][0] = line[x], want[ROWS - 1][x][1] = x < r ? 12 : *say ? 13 : 8;
    put("\33[?25l"); show(); at(s[8], s[9]); put("\33[?25h"); rush();
    char keys[32]; n = sys(READ, 0, (long)keys, sizeof keys, 0, 0); if (n <= 0) break;
    int out_ = 0; say = "";
    for (int i = 0; i < n && !out_; ++i) {
      const u32 did = edit_key(text, TEXT, s, 16, (u8)keys[i]);
      if (did == 1) {
        f = sys(OPENAT, -100, (long)path, 01101, 0644, 0); int o = 0; while (f >= 0 && o < s[0] && (n = sys(WRITE, f, (long)(text + o), s[0] - o, 0, 0)) > 0) o += n;
        if (f >= 0) sys(CLOSE, f, 0, 0, 0, 0);
        char here[72] = ""; const int b = base(path) - path; // the folder it is in
        if (!b) sys(GETCWD, (long)here, sizeof here, 0, 0, 0); else if (b < 60) { memcpy(here, path, b - 1); here[b - 1] = 0; }
        if (f < 0 || o < s[0]) say = "could not save"; else { s[4] = 0; say = !same(here, "/root") ? "saved" : save_file(path) ? "saved, and on the card" : "saved, but not on the card"; }
        leaving = 0; n = 0;
      } else if (did == 2) { if (s[4] && !leaving) { leaving = 1; say = "not saved. ^X again to leave"; } else out_ = 1; }
      else leaving = 0;
    }
    if (out_) break;
  }
  end_show(); return 0;
}

static void clock(void) {
  static const u32 digit[11] = {075557, 026227, 071747, 071717, 055711, 074717, 074757, 071111, 075757, 075717, 002020}; begin_show();
  do {
    i64 t[2]; sys(CLOCK64, 1, (long)t, 0, 0, 0); u32 s = (u32)t[0]; int d[8] = {s / 36000 % 10, s / 3600 % 10, 10, s / 600 % 6, s / 60 % 10, 10, s / 10 % 6, s % 10}; memset(want, 0, sizeof want);
    for (int k = 0, x = 1; k < 8; ++k) { int w = d[k] == 10 ? 3 : 3;
      for (int y = 0; y < 5; ++y) for (int i = 0; i < 3; ++i) if (digit[d[k]] >> (14 - y * 3 - i) & 1) for (int q = 0; q < 2; ++q) { int px = x + i * 2 + q - (d[k] == 10); if (px < COLS) { want[5 + y][px][0] = '#'; want[5 + y][px][1] = 17 + px / 3; } }
      x += d[k] == 10 ? 3 : 7; (void)w; }
    const char *m = "up since the last boot"; for (int i = 0; m[i]; ++i) { want[12][10 + i][0] = m[i]; want[12][10 + i][1] = 8; }
    show();
  } while (!key(250));
  end_show();
}

static void line(const char *name, const char *v) { ink(12); put(name); put("\33[0m"); put(v); }
static void fetch(void) {
  static const char *tux[7] = {"    .--.", "   |o_o |", "   |:_/ |", "  //   \\ \\", " (|     | )", "/'\\_   _/`\\", "\\___)=(___/"};
  char un[6][65]; sys(UNAME, (long)un, 0, 0, 0, 0); u32 si[16]; sys(SYSINFO, (long)si, 0, 0, 0, 0);
  u32 unit = si[13] ? si[13] : 1, total = si[4] * unit >> 10, freek = si[5] * unit >> 10;
  put("\n");
  for (int i = 0; i < 7; ++i) {
    ink(31 - i * 2); put(tux[i]); put("\33[14G");
    switch (i) {
      case 0: ink(13); put("root"); put("\33[0m@"); ink(13); put(un[1]); break;
      case 1: line("os     ", un[0]); ch(' '); { char *r = un[2]; for (int k = 0; r[k] && r[k] != 'm'; ++k) ch(r[k]); } break;
      case 2: line("host   ", "ESP32-C6, 1.47\""); break;
      case 3: line("cpu    ", "rv32ima, imaginary"); break;
      case 4: line("memory ", ""); num(total - freek, 0); put("K / "); num(total, 0); ch('K'); break;
      case 5: line("uptime ", ""); num(si[0] / 60, 0); put("m "); num(si[0] % 60, 0); ch('s'); break;
      case 6: line("shell  ", "hush"); break;
    }
    ch('\n');
  }
  put("\33[14G"); for (int c = 1; c < 7; ++c) { put("\33[4"); ch('0' + c); put("m   "); } put("\33[0m\n\n"); flush();
}

static void help(void) {
  static const char *t[] = {"fetch", "about this system", "donut", "a spinning donut", "blood", "drips and splashes", "rain", "digital rain", "life", "Conway's game of life", "clock", "time since boot", "edit file", "write something", "save", "keep /root on the card", "card", "what is kept there", "led, temp", "the board itself", "top", "running programs", "ls, ps, cat..", "the usual", "reboot", "start again"};
  put("\n"); for (unsigned i = 0; i < sizeof t / sizeof *t; i += 2) { put("  "); ink(12); put(t[i]); put("\33[0m\33[18G"); put(t[i + 1]); ch('\n'); }
  put("\n  "); ink(8); put("any key leaves a show\33[0m\n\n"); flush();
}

static void init(void) {
  static char *env[] = {"PATH=/bin:/sbin:/usr/bin:/usr/sbin", "HOME=/root", "TERM=linux", "USER=root", "COLUMNS=43", "LINES=18", 0};
  sys(MOUNT, (long)"dev", (long)"/dev", (long)"devtmpfs", 0, 0);
  sys(MOUNT, (long)"proc", (long)"/proc", (long)"proc", 0, 0);
  sys(MOUNT, (long)"sys", (long)"/sys", (long)"sysfs", 0, 0);
  sys(SETHOST, (long)"grain", 5, 0, 0, 0); sys(CHDIR, (long)"/root", 0, 0, 0, 0); sys(SETSID, 0, 0, 0, 0, 0);
  long f = sys(OPENAT, -100, (long)"/dev/ttyS0", 2, 0, 0);
  if (f >= 0) for (int i = 0; i < 3; ++i) if (f != i) sys(DUP3, f, i, 0, 0, 0);
  sys(IOCTL, 0, 0x540E, 1, 0, 0); { short w[4] = {ROWS, COLS, 0, 0}; sys(IOCTL, 0, 0x5414, (long)w, 0, 0); }
  static char *const greet[] = {"fetch", 0}, *const shell[] = {"-sh", 0}; put("\33[2J\33[H"); flush();
  int st; long p = spawn("/bin/rice", greet, env); if (p > 0) sys(WAIT4, p, (long)&st, 0, 0, 0);
  load_all();
  for (;;) {
    p = spawn("/bin/sh", shell, env); long g;
    do g = sys(WAIT4, -1, (long)&st, 0, 0, 0); while (g != p && g > 0);
    if (p < 0) { put("could not start the shell\n"); flush(); key(5000); }
  }
}

void begin(long *sp) {
  char **argv = (char **)(sp + 1); const char *n = sp[0] > 0 ? argv[0] : ""; for (const char *q = n; *q; ++q) if (*q == '/') n = q + 1;
  if (same(n, "init")) init();
  else if (same(n, "donut")) donut(); else if (same(n, "blood")) blood(); else if (same(n, "rain")) rain(); else if (same(n, "life")) life(); else if (same(n, "clock")) clock();
  else if (same(n, "menu")) help();
  else if (same(n, "save")) sys(EXIT, save(sp[0] - 1, argv + 1), 0, 0, 0, 0);
  else if (same(n, "card")) sys(EXIT, card(sp[0] - 1, argv + 1), 0, 0, 0, 0);
  else if (same(n, "led")) sys(EXIT, light(sp[0] - 1, argv + 1), 0, 0, 0, 0);
  else if (same(n, "temp")) sys(EXIT, temp(), 0, 0, 0, 0);
  else if (same(n, "edit")) { if (sp[0] == 2) sys(EXIT, text_editor(argv[1]), 0, 0, 0, 0); put("edit needs the name of one file\n"); flush(); }
  else if (same(n, "reboot") || same(n, "poweroff")) sys(REBOOT, 0xfee1dead, 672274793, *n == 'r' ? 0x01234567 : 0x4321fedc, 0, 0);
  else fetch();
  sys(EXIT, 0, 0, 0, 0, 0);
}
