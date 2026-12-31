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
enum { SIGACTION = 134, GETCWD = 17, DUP3 = 24, IOCTL = 29, MOUNT = 40, CHDIR = 49, OPENAT = 56, CLOSE = 57, GETDENTS = 61, READ = 63, WRITE = 64, EXIT = 93, REBOOT = 142, SETSID = 157, UNAME = 160, SETHOST = 161, SYSINFO = 179, UNLINKAT = 35, MUNMAP = 215, EXECVE = 221, MMAP = 222, WAIT4 = 260, CLOCK64 = 403, SLEEP64 = 407, POLL64 = 414 };

// Starts another program. There is no memory protection, so the child borrows our memory until it execs.
long spawn(const char *path, char *const *argv, char *const *envp);
asm("spawn: mv t0,a0; mv t1,a1; mv t2,a2; li a0,0x4111; li a1,0; li a2,0; li a3,0; li a4,0; li a7,220; ecall\n"
    " bnez a0,1f; mv a0,t0; mv a1,t1; mv a2,t2; li a7,221; ecall; li a0,127; li a7,93; ecall\n1: ret\n");
asm(".section .text.start,\"ax\"; .globl _start; _start: mv a0,sp; andi sp,sp,-16; call begin; 1: j 1b; .text");

void *memset(void *d, int v, unsigned n) { u8 *p = d; while (n--) *p++ = v; return d; }
void *memcpy(void *d, const void *s, unsigned n) { u8 *p = d; const u8 *q = s; while (n--) *p++ = *q++; return d; }
// Dividing 64-bit numbers, which the compiler leaves to a library that we do not have
static u64 divide(u64 a, u64 b, u64 *rest) { u64 q = 0, r = 0; for (int i = 0; i < 64; ++i) { r = r << 1 | a >> 63; a <<= 1; q <<= 1; if (r >= b) r -= b, q |= 1; } *rest = r; return q; }
i64 __divdi3(i64 a, i64 b) { u64 r; const u64 q = divide(a < 0 ? -(u64)a : a, b < 0 ? -(u64)b : b, &r); return (a < 0) != (b < 0) ? -q : q; }
i64 __moddi3(i64 a, i64 b) { u64 r; divide(a < 0 ? -(u64)a : a, b < 0 ? -(u64)b : b, &r); return a < 0 ? -r : r; }
u64 __udivdi3(u64 a, u64 b) { u64 r; return divide(a, b, &r); }
u64 __umoddi3(u64 a, u64 b) { u64 r; divide(a, b, &r); return r; }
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

// ---- the card's folder, and the board itself: see Grain/home.h ----
enum { LIST = 1, OPEN, CREATE, GET, PUT, DONE, REMOVE, LED, TEMPERATURE, BUTTON, THEME, BRIGHTNESS, STATS };
static int board(int what, const void *p, int n) {
  static volatile struct { u32 what; const void *p; int n, result; } r; r.what = what; r.p = p; r.n = n; r.result = -1;
  asm volatile("" ::: "memory"); *(volatile u32 *)0x10002000 = (u32)&r; asm volatile("" ::: "memory"); return r.result;
}

static u64 now(void) { i64 t[2]; sys(CLOCK64, 1, (long)t, 0, 0, 0); return (u64)t[0] * 1000 + (u32)t[1] / 1000000; }
static u32 seed = 1;
static u8 shared[5888] __attribute__((aligned(8))); // room that each program uses in its own way, since only one runs at a time in here
static u32 rnd(void) { seed ^= seed << 13; seed ^= seed >> 17; seed ^= seed << 5; return seed; }

// Waits up to so many ms (-1: for as long as it takes) and returns a key: a character, or one of these.
enum { UP = 1, DOWN, LEFT, RIGHT, PAGE_UP, PAGE_DOWN, ENTER = 10, BACK = 27, SPACE = 32 };
static char typed[32]; static int typedAt, typedEnd;
static int more_keys(int ms) {
  if (typedAt < typedEnd) return 1;
  struct { int fd; short want, got; } p = {0, 1, 0}; i64 t[2] = {ms / 1000, (i64)(ms % 1000) * 1000000};
  if (sys(POLL64, (long)&p, 1, ms < 0 ? 0 : (long)t, 0, 8) <= 0) return 0;
  typedAt = 0; typedEnd = sys(READ, 0, (long)typed, sizeof typed, 0, 0); if (typedEnd <= 0) { typedEnd = 0; sys(EXIT, 0, 0, 0, 0, 0); }
  return 1;
}
static int get_key(int ms) {
  if (!more_keys(ms)) return 0;
  int c = typed[typedAt++]; if (c == 3) return BACK; if (c == 13) return ENTER; if (c != 27) return c;
  if (!more_keys(30)) return BACK;
  c = typed[typedAt++]; if (c != '[' && c != 'O') return BACK;
  do { if (!more_keys(30)) return BACK; c = typed[typedAt++]; } while (c < 64);
  if (c == '~') { const char n = typed[typedAt - 2]; return n == '5' ? PAGE_UP : n == '6' ? PAGE_DOWN : '?'; }
  return c >= 'A' && c <= 'D' ? c == 'A' ? UP : c == 'B' ? DOWN : c == 'C' ? RIGHT : LEFT : '?';
}
static int key(int ms) { if (!get_key(ms)) return 0; typedAt = typedEnd = 0; return 1; } // any key leaves a show
static u32 tty[15]; static u8 was[ROWS][COLS][2], want[ROWS][COLS][2];
enum { MENU = 1, SHOW, GAME, EDITOR, PROGRAM }; // what the board's button is used for
static void begin_show(void) {
  sys(IOCTL, 0, 0x5401, (long)tty, 0, 0); u32 raw[15]; memcpy(raw, tty, sizeof raw);
  raw[3] &= ~(2u | 8u); // no line editing, no echo; Ctrl-C still works
  sys(IOCTL, 0, 0x5402, (long)raw, 0, 0); put("\33[?25l\33[2J"); flush(); sys(IOCTL, 0, 0x5409, 1, 0, 0); seed = (u32)now() | 1; board(BUTTON, 0, SHOW);
  memset(want, 0, sizeof want); for (int y = 0; y < ROWS; ++y) for (int x = 0; x < COLS; ++x) was[y][x][0] = ' ';
}
static void keys_only(int use) { u32 raw[15]; memcpy(raw, tty, sizeof raw); raw[3] &= ~(1u | 2u | 8u); sys(IOCTL, 0, 0x5402, (long)raw, 0, 0); board(BUTTON, 0, use); } // Ctrl-C is a key too
static void end_show(void) { sys(IOCTL, 0, 0x5402, (long)tty, 0, 0); put("\33[0m\33[2J\33[H\33[?25h"); flush(); }

// Only what changed is sent, so a show is as fast as it can be.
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
  u8 (*const depth)[COLS] = (void *)shared; i32 A = 0, B = 0; begin_show();
  do {
    memset(want, 0, sizeof want); memset(depth, 0, ROWS * COLS);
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
  u8 (*const a)[COLS] = (void *)shared, (*const b)[COLS] = a + ROWS; int still = 999; begin_show();
  do {
    if (still > 200) { still = 0; for (int y = 0; y < ROWS; ++y) for (int x = 0; x < COLS; ++x) a[y][x] = rnd() % 3 == 0; }
    for (int y = 0; y < ROWS; ++y) for (int x = 0; x < COLS; ++x) {
      int n = 0; for (int dy = -1; dy <= 1; ++dy) for (int dx = -1; dx <= 1; ++dx) if (dx | dy) n += a[(y + dy + ROWS) % ROWS][(x + dx + COLS) % COLS] != 0;
      int age = a[y][x]; b[y][x] = age ? (n == 2 || n == 3 ? (age < 14 ? age + 1 : 14) : 0) : n == 3;
      want[y][x][0] = b[y][x] ? (b[y][x] == 1 ? 'o' : 'O') : ' '; want[y][x][1] = 31 - b[y][x];
    }
    memcpy(a, b, ROWS * COLS); ++still; show();
  } while (!key(80));
  end_show();
}

// This one is written in Blood (blood/liquid/liquid.blood), down to the text it sends to the terminal.
u32 liquid_frame(i32 *s, u32 sn, u8 *was, u32 wn, u8 *to, u32 tn, u32 luck);
void __blood_trap_bounds_check_id(void) { end_show(); put("blood: out of bounds\n"); flush(); for (;;) sys(EXIT, 1, 0, 0, 0, 0); }
void __blood_trap_assertion_failed_id(void) { __blood_trap_bounds_check_id(); }
void __blood_trap_division_by_zero_id(void) { __blood_trap_bounds_check_id(); }
void __blood_trap_integer_overflow_id(void) { __blood_trap_bounds_check_id(); }
static void blood(void) {
  static i32 s[288]; begin_show();
  do { used = liquid_frame(s, 288, was[0][0], sizeof was, (u8 *)out, sizeof out, seed); rush(); } while (!key(40));
  end_show();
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
  for (int i = 0; i < 100 && (size = board(LIST, name, i)) >= 0; ++i) if (size <= 1 << 20 && load_file(name) && name[0] != '.') ++files;
  if (files) { put("  "); ink(8); num(files, 0); put(files > 1 ? " files" : " file"); put(" from the card\33[0m\n\n"); flush(); }
}
static int save(int n, char **files) {
  int saved = 0, bad = 0;
  if (n) for (int i = 0; i < n; ++i) { if (save_file(files[i])) ++saved; else { put("could not save "); put(files[i]); ch('\n'); ++bad; } }
  else {
    u8 *const d = shared; const long f = sys(OPENAT, -100, (long)"/root", 0200000, 0, 0); long got; sys(CHDIR, (long)"/root", 0, 0, 0, 0);
    while (f >= 0 && (got = sys(GETDENTS, f, (long)d, 2048, 0, 0)) > 0) for (long o = 0; o < got; o += d[o + 16] | d[o + 17] << 8) {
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
  s[0] = used_; s[5] = -1; begin_show(); { u32 raw[15]; memcpy(raw, tty, sizeof raw); raw[0] &= ~0x400u; raw[3] &= ~(1u | 2u | 8u); sys(IOCTL, 0, 0x5402, (long)raw, 0, 0); board(BUTTON, 0, EDITOR); } // Ctrl-S and Ctrl-C are keys here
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

// Text on the page, and big characters in the middle of it: digits, 10 for a colon, 11 for a point
static void text(int x, int y, const char *s, int c) { for (; *s && x < COLS; ++s, ++x) if (x >= 0) { want[y][x][0] = *s; want[y][x][1] = c; } }
static void middle(int y, const char *s, int c) { text((COLS - len(s)) / 2, y, s, c); }
static int number(int x, int y, u32 v, int c) { char b[11]; int n = 10; b[n] = 0; do b[--n] = '0' + v % 10; while (v /= 10); text(x, y, b + n, c); return x + 10 - n; }
static void digits(const int *d, int n) {
  static const u32 digit[12] = {075557, 026227, 071747, 071717, 055711, 074717, 074757, 071111, 075757, 075717, 002020, 000002};
  int wide = -1; for (int k = 0; k < n; ++k) wide += d[k] > 9 ? 3 : 7;
  for (int k = 0, x = (COLS - wide) / 2; k < n; ++k) { const int small = d[k] == 10 || d[k] == 11;
    for (int y = 0; y < 5; ++y) for (int i = 0; i < 3; ++i) if (digit[d[k]] >> (14 - y * 3 - i) & 1) for (int q = 0; q < 2; ++q) { const int px = x + i * 2 + q - small; if (px < COLS) { want[5 + y][px][0] = '#'; want[5 + y][px][1] = 17 + px / 3; } }
    x += small ? 3 : 7; }
}
static void hms(u32 s) { // 12:34, then 1:23:45, and from ten hours 12:34 again, because there is no room for more
  const int d[8] = {s / 36000 % 10, s / 3600 % 10, 10, s / 600 % 6, s / 60 % 10, 10, s / 10 % 6, s % 10}; memset(want, 0, sizeof want);
  if (s < 3600) digits(d + 3, 5); else if (s < 36000) digits(d + 1, 7); else { digits(d, 5); middle(11, "hours and minutes", 8); }
}
static void clock(void) {
  begin_show();
  do { hms(now() / 1000); middle(12, "up since the last boot", 8); show(); } while (!key(250));
  end_show();
}
static int stopwatch(void) {
  u64 since = 0, before = 0; int going = 0; begin_show(); keys_only(GAME);
  for (;;) {
    const u32 t = before + (going ? now() - since : 0), s = t / 1000; const int d[7] = {s / 600 % 6, s / 60 % 10, 10, s / 10 % 6, s % 10, 11, t / 100 % 10};
    memset(want, 0, sizeof want); digits(d, 7); middle(12, going ? "going" : t ? "stopped" : "ready", going ? 10 : 8); middle(17, "space: start, stop  r: zero  q: leave", 8); show();
    const int k = get_key(going ? 40 : -1);
    if (k == SPACE || k == ENTER) { if (going) before += now() - since; else since = now(); going = !going; }
    else if (k == 'r') { before = 0; since = now(); } else if (k == 'q' || k == BACK) break;
  }
  end_show(); return 0;
}
static int timer(const char *s) { // minutes, or seconds with an s behind it
  u32 v = 0; const char *q = s; while (*q >= '0' && *q <= '9' && v < 100000) v = v * 10 + *q++ - '0';
  const u32 secs = *q == 's' ? v : v * 60; if (q == s || (*q && !same(q, "s") && !same(q, "m")) || !secs || secs >= 360000) { put("timer 5 is five minutes, timer 30s is\nthirty seconds\n"); flush(); return 1; }
  const u64 end = now() + (u64)secs * 1000; begin_show(); keys_only(GAME); int left = 1;
  do { const u64 t = now(); left = end > t ? (u32)(end - t + 999) / 1000 : 0; hms(left); middle(12, "q: stop", 8); show(); const int k = left ? get_key(100) : 0; if (k == 'q' || k == BACK) { end_show(); return 1; } } while (left);
  for (int on = 1;; on = !on) { board(LED, 0, on ? 0x600000 : 0); hms(0); middle(12, on ? "* time is up *" : "  time is up  ", 9); show(); if (key(400)) break; }
  board(THEME, 0, board(THEME, 0, -1)); end_show(); return 0; // the theme puts its own color back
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

#include "more.h"

static void help(void) {
  static const char *t[] = {"menu", "all of this, to pick from", "donut, blood", "shows, and also", "", "rain life stars fire", "", "pipes clock", "snake, hop", "games, and also", "", "2048 blocks", "edit, view", "write or read a file", "save, card", "files that last", "calc, dice", "sums and luck", "timer 5", "and stopwatch", "led, temp", "the board itself", "theme, bright", "how it looks", "fetch, stats", "about this system", "ls, ps, top..", "the usual"};
  put("\n"); for (unsigned i = 0; i < sizeof t / sizeof *t; i += 2) { put("  "); ink(12); put(t[i]); put("\33[0m\33[18G"); put(t[i + 1]); ch('\n'); }
  ch('\n'); flush();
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
  for (int g = 0; g < GAMES; ++g) if (same(n, games[g].name)) { game(g); sys(EXIT, 0, 0, 0, 0, 0); }
  if (same(n, "init")) init();
  else if (same(n, "donut")) donut(); else if (same(n, "blood")) blood(); else if (same(n, "rain")) rain(); else if (same(n, "life")) life(); else if (same(n, "clock")) clock();
  else if (same(n, "stars")) stars(); else if (same(n, "fire")) fire(); else if (same(n, "pipes")) pipes();
  else if (same(n, "commands")) help();
  else if (same(n, "menu")) menu(argv + sp[0] + 1);
  else if (same(n, "stopwatch")) stopwatch();
  else if (same(n, "timer")) sys(EXIT, timer(sp[0] > 1 ? argv[1] : ""), 0, 0, 0, 0);
  else if (same(n, "calc")) sys(EXIT, calc(sp[0] - 1, argv + 1), 0, 0, 0, 0);
  else if (same(n, "dice")) dice(sp[0] > 1 ? argv[1] : "6");
  else if (same(n, "stats")) stats();
  else if (same(n, "theme")) sys(EXIT, theme(sp[0] > 1 ? argv[1] : ""), 0, 0, 0, 0);
  else if (same(n, "bright")) sys(EXIT, bright(sp[0] > 1 ? argv[1] : ""), 0, 0, 0, 0);
  else if (same(n, "view")) { if (sp[0] == 2) sys(EXIT, view(argv[1]), 0, 0, 0, 0); put("view needs the name of one file\n"); flush(); }
  else if (same(n, "save")) sys(EXIT, save(sp[0] - 1, argv + 1), 0, 0, 0, 0);
  else if (same(n, "card")) sys(EXIT, card(sp[0] - 1, argv + 1), 0, 0, 0, 0);
  else if (same(n, "led")) sys(EXIT, light(sp[0] - 1, argv + 1), 0, 0, 0, 0);
  else if (same(n, "temp")) sys(EXIT, temp(), 0, 0, 0, 0);
  else if (same(n, "edit")) { if (sp[0] == 2) sys(EXIT, text_editor(argv[1]), 0, 0, 0, 0); put("edit needs the name of one file\n"); flush(); }
  else if (same(n, "reboot") || same(n, "poweroff")) sys(REBOOT, 0xfee1dead, 672274793, *n == 'r' ? 0x01234567 : 0x4321fedc, 0, 0);
  else fetch();
  sys(EXIT, 0, 0, 0, 0, 0);
}
