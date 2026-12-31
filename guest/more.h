// SPDX-License-Identifier: MIT
// More of rice.c: extra shows, the games, small tools, and the menu that leads to all of them.

// ---- shows ----
static void stars(void) {
  i32 *const x = (i32 *)shared, *const y = x + 60, *const z = y + 60; begin_show();
  do {
    memset(want, 0, sizeof want);
    for (int i = 0; i < 60; ++i) {
      if ((z[i] -= 5) <= 4) x[i] = (i32)(rnd() % 4000) - 2000, y[i] = (i32)(rnd() % 1600) - 800, z[i] = 60 + rnd() % 200;
      const int a = COLS / 2 + x[i] / z[i], b = ROWS / 2 + y[i] / z[i]; if ((u32)a >= COLS || (u32)b >= ROWS) { z[i] = 0; continue; }
      want[b][a][0] = z[i] < 60 ? '@' : z[i] < 110 ? '*' : z[i] < 180 ? '+' : '.'; want[b][a][1] = z[i] < 60 ? 15 : 31 - z[i] / 18;
    }
    show();
  } while (!key(30));
  end_show();
}
static void fire(void) {
  u8 (*const heat)[COLS] = (void *)shared; begin_show();
  do {
    for (int x = 0; x < COLS; ++x) heat[ROWS][x] = rnd() % 3 ? 63 : 20;
    for (int y = 0; y < ROWS; ++y) for (int x = 0; x < COLS; ++x) {
      const int a = x ? x - 1 : 0, b = x < COLS - 1 ? x + 1 : x; int h = (heat[y + 1][a] + heat[y + 1][x] * 2 + heat[y + 1][b]) / 4 - (int)(rnd() >> 7 & 7); heat[y][x] = h = h < 0 ? 0 : h;
      want[y][x][0] = " ..::-=+*%#@@@@@"[h >> 2]; want[y][x][1] = h > 44 ? 15 : h > 30 ? 11 : h > 14 ? 9 : 1;
    }
    show();
  } while (!key(40));
  end_show();
}
static void pipes(void) {
  int x = 0, y = 0, way = 0, left = 0, laid = 999, c = 0; begin_show();
  do {
    if (laid > 420) { memset(want, 0, sizeof want); laid = 0; left = 0; }
    if (!left) { x = rnd() % COLS; y = rnd() % ROWS; way = rnd() & 3; left = 40 + rnd() % 60; c = 9 + rnd() % 6; }
    int turn = way; if (rnd() % 5 == 0) turn = (way + (rnd() & 1 ? 1 : 3)) & 3;
    want[y][x][0] = turn != way ? '+' : way & 1 ? '|' : '='; want[y][x][1] = c; way = turn; --left; ++laid;
    x = (x + (way == 0 ? 1 : way == 2 ? COLS - 1 : 0)) % COLS; y = (y + (way == 1 ? 1 : way == 3 ? ROWS - 1 : 0)) % ROWS; show();
  } while (!key(30));
  end_show();
}

// ---- games: what happens in them is written in Blood (blood/play/play.blood) ----
u32 play_step(u32 game, i32 *s, u32 sn, u8 *page, u32 pn, u32 key, u32 luck);
enum { GAMES = 4 };
static const struct { const char *name, *what, *hint; int slow, fast, each; } games[GAMES] = { // ms for a step, at first and at best, and how much a point takes off
  {"snake", "eat, and mind your tail", "arrows", 150, 70, 2}, {"hop", "one button, many fences", "space", 48, 30, 1}, {"2048", "slide the numbers", "arrows", 0, 0, 0}, {"blocks", "fill the rows", "arrows, space", 45, 45, 0}};
static const char SCORES[] = "/root/.scores"; static u32 best[GAMES];
static void read_scores(void) {
  char b[64]; const long f = sys(OPENAT, -100, (long)SCORES, 0, 0, 0); if (f < 0) return;
  const long n = sys(READ, f, (long)b, sizeof b, 0, 0); sys(CLOSE, f, 0, 0, 0, 0); memset(best, 0, sizeof best);
  for (int i = 0, g = 0; i < n && g < GAMES; ++i) if (b[i] == '\n') ++g; else if (b[i] >= '0' && b[i] <= '9') best[g] = best[g] * 10 + b[i] - '0';
}
static void write_scores(void) {
  const long f = sys(OPENAT, -100, (long)SCORES, 01101, 0644, 0); if (f < 0) return;
  used = 0; for (int g = 0; g < GAMES; ++g) { num(best[g], 0); ch('\n'); }
  const int ok = sys(WRITE, f, (long)out, used, 0, 0) == used; used = 0; sys(CLOSE, f, 0, 0, 0, 0); if (ok) save_file(SCORES);
}
static void game(int g) {
  i32 *const s = (i32 *)shared; read_scores(); begin_show(); keys_only(GAME);
  for (int again = 1; again;) {
    memset(s, 0, 2048); u32 over = 0; int k = 0; u64 due = now();
    while (!over) {
      const int turn = k == UP || k == 'w' || k == 'k' ? 1 : k == DOWN || k == 's' || k == 'j' ? 2 : k == LEFT || k == 'a' || k == 'h' ? 3 : k == RIGHT || k == 'd' || k == 'l' ? 4 : k == SPACE || k == ENTER ? 5 : 0;
      over = play_step(g, s, 512, want[0][0], (ROWS - 1) * COLS * 2, turn, rnd());
      memset(want[ROWS - 1], 0, sizeof want[0]); text(0, ROWS - 1, games[g].name, 12); int x = number(len(games[g].name) + 1, ROWS - 1, s[1], 15);
      if (best[g]) { text(x + 1, ROWS - 1, "best", 8); number(x + 6, ROWS - 1, best[g], 8); }
      if (!over) text(COLS - 1 - len(games[g].hint), ROWS - 1, games[g].hint, 8);
      if (g == 3) text(29, 1, "next", 8), text(29, 8, "rows", 8);
      show(); if (over) break;
      if (!games[g].slow) k = get_key(-1);
      else { int ms = games[g].slow - s[1] * games[g].each; if (ms < games[g].fast) ms = games[g].fast; due += ms; k = 0; u64 t = now(); if (t > due) due = t; // steps keep their pace, whatever is pressed
        do { const int p = get_key(k ? 0 : (int)(due - t)); if (p) k = p; t = now(); if (k && t < due) { const i64 rest[2] = {0, (i64)(due - t) * 1000000}; sys(SLEEP64, 1, 0, (long)rest, 0, 0); t = due; } } while (t < due); }
      if (k == 'q' || k == BACK) { if ((u32)s[1] > best[g]) { best[g] = s[1]; write_scores(); } end_show(); return; }
    }
    const int won = (u32)s[1] > best[g]; if (won) { best[g] = s[1]; write_scores(); }
    memset(want[ROWS - 2], 0, sizeof want[0]); memset(want[ROWS - 1], 0, sizeof want[0]); middle(ROWS - 2, won ? "a new best score!" : "game over", won ? 11 : 9); number(0, ROWS - 1, s[1], 15); text(12, ROWS - 1, "space: again  q: leave", 8); show();
    const u64 calm = now() + 700; while (now() < calm) get_key(100); // keys that were still meant for the game
    for (;;) { k = get_key(-1); if (k == SPACE || k == ENTER) break; if (k == 'q' || k == BACK) { again = 0; break; } }
  }
  end_show();
}

// ---- tools ----
// Sums, with four places after the point
static const char *sum_at; static const char *sum_bad; static int sum_deep;
static i64 sum(void);
static void skip(void) { while (*sum_at == ' ') ++sum_at; }
static i64 small(i64 v) { if (v > 90000000000000000ll || v < -90000000000000000ll) sum_bad = "too big"; return v; }
static i64 value(void) {
  skip(); if (++sum_deep > 30) { sum_bad = "too deep"; --sum_deep; return 0; }
  i64 v = 0; const char c = *sum_at;
  if (c == '-') { ++sum_at; v = -value(); }
  else if (c == '(') { ++sum_at; v = sum(); skip(); if (*sum_at == ')') ++sum_at; else if (!sum_bad) sum_bad = "a ) is missing"; }
  else if ((c >= '0' && c <= '9') || c == '.') {
    int n = 0; while (*sum_at >= '0' && *sum_at <= '9') { if (++n > 12) sum_bad = "too big"; if (!sum_bad) v = v * 10 + *sum_at - '0'; ++sum_at; } v *= 10000;
    if (*sum_at == '.') { ++sum_at; for (int p = 1000; *sum_at >= '0' && *sum_at <= '9'; ++sum_at, p /= 10) v += (*sum_at - '0') * p; }
  } else if (!sum_bad) sum_bad = "that is not a sum";
  --sum_deep; return v;
}
static i64 times(i64 a, i64 b) { // a * b / 10000, without going past 64 bits
  const int minus = (a < 0) != (b < 0); if (a < 0) a = -a; if (b < 0) b = -b;
  if (b && a / 10000 > 90000000000000000ll / b) { sum_bad = "too big"; return 0; }
  const i64 v = a / 10000 * b + (a % 10000 * (b / 10000)) + a % 10000 * (b % 10000) / 10000; return small(minus ? -v : v);
}
static i64 product(void) {
  i64 v = value();
  for (;;) { skip(); const char c = *sum_at; if (sum_bad || (c != '*' && c != 'x' && c != '/' && c != '%')) return v; ++sum_at; const i64 w = value(); if (sum_bad) return 0;
    if (c == '*' || c == 'x') { v = times(v, w); continue; }
    if (!w) { sum_bad = "cannot divide by zero"; return 0; }
    if (c == '%') { v %= w; continue; }
    if (v > 900000000000000ll || v < -900000000000000ll) { sum_bad = "too big"; return 0; }
    v = v * 10000 / w; }
}
static i64 sum(void) { i64 v = product(); for (;;) { skip(); const char c = *sum_at; if (sum_bad || (c != '+' && c != '-')) return v; ++sum_at; const i64 w = product(); v = small(c == '+' ? v + w : v - w); } }
static int work_out(const char *s) {
  sum_at = s; sum_bad = 0; sum_deep = 0; i64 v = sum(); skip(); if (!sum_bad && *sum_at) sum_bad = "that is not a sum";
  if (sum_bad) { put(sum_bad); ch('\n'); flush(); return 1; }
  if (v < 0) { ch('-'); v = -v; } i64 whole = v / 10000; char b[20]; int n = 0; do b[n++] = '0' + whole % 10; while (whole /= 10); while (n) ch(b[--n]);
  int part = v % 10000; if (part) { ch('.'); for (int p = 1000; part; p /= 10) { ch('0' + part / p); part %= p; } }
  ch('\n'); flush(); return 0;
}
static int calc(int n, char **a) {
  static char b[256]; int k = 0;
  if (n) { for (int i = 0; i < n; ++i) { for (const char *s = a[i]; *s && k < 254; ++s) b[k++] = *s; if (k < 254) b[k++] = ' '; } b[k] = 0; return work_out(b); }
  put("Type a sum, like 12.5 * (3 + 4).\nAn empty line leaves.\n");
  for (;;) { ink(12); put("= \33[0m"); flush(); const long got = sys(READ, 0, (long)b, sizeof b - 1, 0, 0); if (got <= 1) return 0; b[got - (b[got - 1] == '\n')] = 0; work_out(b); }
}
static void dice(const char *s) {
  u32 sides = 0; while (*s >= '0' && *s <= '9' && sides < 100000) sides = sides * 10 + *s++ - '0';
  if (*s || sides < 2) { put("dice, or dice 20 for twenty sides\n"); flush(); return; }
  i64 t[2]; sys(CLOCK64, 1, (long)t, 0, 0, 0); seed = ((u32)t[1] ^ (u32)t[0] * 7919) | 1; for (int i = 0; i < 8; ++i) rnd(); num(rnd() % sides + 1, 0); ch('\n'); flush();
}
static int view(const char *path) { // a page at a time
  int *const start = (int *)shared; u8 *b = (u8 *)sys6(MMAP, 0, TEXT, 3, 0x22, -1, 0); if ((u32)b > 0xfffff000u) { put("not enough memory\n"); flush(); return 1; }
  const long f = sys(OPENAT, -100, (long)path, 0, 0, 0); int size = 0; long n = f < 0 ? -1 : 0; while (f >= 0 && size < TEXT && (n = sys(READ, f, (long)(b + size), TEXT - size, 0, 0)) > 0) size += n;
  if (f >= 0) sys(CLOSE, f, 0, 0, 0, 0);
  if (n < 0) { put("cannot read that\n"); flush(); return 1; }
  begin_show(); keys_only(GAME);
  for (int page = 0;;) {
    int i = start[page], x = 0, y = 0; memset(want, 0, sizeof want);
    while (i < size) { const u8 c = b[i]; if (c != '\n' && x >= COLS) { x = 0; ++y; } if (y >= ROWS - 1) break; ++i; if (c == '\n') { x = 0; ++y; } else if (c == '\t') x = (x | 3) + 1; else if (c != '\r') { want[y][x][0] = c >= 32 && c < 127 ? c : '?'; want[y][x][1] = 15; ++x; } }
    const int last = i >= size; text(0, ROWS - 1, base(path), 12); text(COLS - 24, ROWS - 1, last ? "the end  q: leave" : "space: more  q: leave", 8); show();
    const int k = get_key(-1); if (k == 'q' || k == BACK || (last && (k == SPACE || k == ENTER))) break;
    if ((k == UP || k == LEFT || k == 'k' || k == 'b') && page) --page; else if (!last && page < 999 && (k == SPACE || k == ENTER || k == DOWN || k == RIGHT || k == 'j')) start[++page] = i;
  }
  end_show(); return 0;
}
static void bar(int y, u32 part, u32 whole) { const u32 n = whole ? part * 25 / whole : 0; for (u32 i = 0; i < 25; ++i) { want[y][15 + i][0] = i < n ? '#' : '.'; want[y][15 + i][1] = i < n ? 18 + i / 2 : 8; } }
static void stats(void) {
  static u32 v[16]; begin_show();
  do {
    board(STATS, v, 0); const int t = board(TEMPERATURE, 0, 0); u32 si[16]; sys(SYSINFO, (long)si, 0, 0, 0, 0); const u32 unit = si[13] ? si[13] : 1, total = si[4] * unit >> 10, busy = total - (si[5] * unit >> 10); int x;
    memset(want, 0, sizeof want); text(1, 1, "the board, right now", 13);
    static const char *const names[] = {"on for", "temperature", "speed", "worked", "Linux memory", "", "chip memory", "card read", "card written", "card waits", "card errors"}; for (int i = 0; i < 11; ++i) text(1, 3 + i, names[i], 12);
    x = number(15, 3, v[0] / 60000, 15); text(x, 3, "m", 15); x = number(x + 2, 3, v[0] / 1000 % 60, 15); text(x, 3, "s", 15);
    x = number(15, 4, t / 10, 15); text(x, 4, ".", 15); x = number(x + 1, 4, t % 10, 15); text(x, 4, " C", 15);
    x = number(15, 5, v[2] / 10, 15); text(x, 5, ".", 15); x = number(x + 1, 5, v[2] % 10, 15); text(x, 5, " million a second", 15);
    x = number(15, 6, v[1], 15); text(x, 6, " million steps", 15);
    x = number(15, 7, busy, 15); text(x, 7, "K of", 15); x = number(x + 5, 7, total, 15); text(x, 7, "K", 15); bar(8, busy, total);
    x = number(15, 9, v[7] >> 10, 15); text(x, 9, "K free", 15);
    x = number(15, 10, v[3], 15); text(x, 10, " times", 15); x = number(15, 11, v[4], 15); text(x, 11, " times", 15); x = number(15, 12, v[5] / 1000, 15); text(x, 12, "s in all", 15); number(15, 13, v[6], v[6] ? 9 : 10);
    middle(17, "any key leaves", 8); show();
  } while (!key(1000));
  end_show();
}
static const char *const themes[] = {"tokyo", "catppuccin", "gruvbox", "nord", "rice"}; enum { THEMES = 5 };
static int theme(const char *s) {
  for (int i = 0; i < THEMES; ++i) if (same(s, themes[i])) return board(THEME, 0, i) != i;
  put("theme "); for (int i = 0; i < THEMES; ++i) { put(themes[i]); put(i == THEMES - 1 ? "\nnow: " : i == 3 ? "\nor " : ", "); } put(themes[board(THEME, 0, -1) % THEMES]); ch('\n'); flush(); return *s != 0;
}
static int bright(const char *s) {
  u32 v = 0; const char *q = s; while (*q >= '0' && *q <= '9' && v < 1000) v = v * 10 + *q++ - '0';
  if (q != s && !*q && v >= 5 && v <= 100) return board(BRIGHTNESS, 0, v * 255 / 100) < 0;
  put("bright 5 to bright 100\nnow: "); num((board(BRIGHTNESS, 0, -1) * 100 + 127) / 255, 0); ch('\n'); flush(); return *s != 0;
}

// ---- the menu ----
struct item { const char *name, *what; };
static char *const *menu_env; static int by_letter; // in a long list, letters look for a name
// Shows a list and returns which one was chosen, or -1 to go back. The last line always goes back, for the button.
static int choose(const char *title, const struct item *it, int n, int on, const char *back) {
  keys_only(MENU);
  for (int top = 0;;) {
    if (on < top) top = on;
    if (on > top + 12) top = on - 12;
    memset(want, 0, sizeof want); text(1, 0, title, 13); for (int x = 1; x < COLS - 1; ++x) want[1][x][0] = '-', want[1][x][1] = 17 + x / 3;
    for (int i = top; i <= n && i < top + 13; ++i) { const int y = 3 + i - top, here = i == on; if (here) text(1, y, ">", 11); text(3, y, i < n ? it[i].name : back, here ? 15 : i < n ? 12 : 8); if (i < n && it[i].what) { const int x = len(it[i].name) + 5; text(x < 16 ? 16 : x, y, it[i].what, here ? 15 : 8); } }
    if (top) text(COLS - 5, 2, "more", 8);
    if (top + 13 <= n) text(COLS - 5, 16, "more", 8);
    middle(17, "button: tap next, hold choose", 8); show();
    const int k = get_key(-1); int jump = 0;
    if (by_letter && k > ' ') for (int i = 1; i <= n && !jump; ++i) if (it[(on + i) % n].name[0] == k) { on = (on + i) % n; jump = 1; } // the next one that starts with it
    if (jump) continue;
    if (k == DOWN || k == 'j' || k == SPACE || k == 9) on = on == n ? 0 : on + 1; else if (k == UP || k == 'k') on = on ? on - 1 : n;
    else if (k == ENTER || k == RIGHT || k == 'l') return on == n ? -1 : on; else if (k == LEFT || k == 'h' || k == BACK || k == 'q') return -1;
    else if (k == PAGE_DOWN) on = on + 13 > n ? n : on + 13; else if (k == PAGE_UP) on = on < 13 ? 0 : on - 13;
  }
}
// Runs a program and comes back. With stay, what it printed is left on the screen until a key.
static void interrupted(int n) { (void)n; } // Ctrl-C is for the program, not for the menu
static void run_with(const char *path, const char *const *av, int stay) {
  int st; end_show(); if (stay) board(BUTTON, 0, PROGRAM);
  const long p = spawn(path, (char *const *)av, menu_env); if (p > 0) sys(WAIT4, p, (long)&st, 0, 0, 0);
  if (stay) { put("\33[0m\33[?25h\n"); ink(8); put("any key goes back\33[0m"); flush(); u32 raw[15]; memcpy(raw, tty, sizeof raw); raw[3] &= ~(1u | 2u | 8u); sys(IOCTL, 0, 0x5402, (long)raw, 0, 0); board(BUTTON, 0, SHOW); key(-1); }
  sys(IOCTL, 0, 0x5402, (long)tty, 0, 0); // it may have been stopped before it could do this
  begin_show();
}
static void run(const char *name, const char *arg, int stay) { char path[32] = "/bin/"; memcpy(path + 5, name, len(name) + 1); const char *av[] = {name, arg, 0}; run_with(path, av, stay); }
static void shell(const char *what, int stay) { const char *av[] = {"sh", "-c", what, 0}; run_with("/bin/sh", av, stay); }
static void list(const char *title, const struct item *it, int n) { for (int on = 0; (on = choose(title, it, n, on, "back")) >= 0;) run(it[on].name, 0, 0); }
#define COUNT(a) ((int)(sizeof a / sizeof *a))
static void menu_games(void) {
  static struct item it[GAMES]; static char what[GAMES][40];
  for (int on = 0;;) {
    read_scores();
    for (int g = 0; g < GAMES; ++g) { it[g].name = games[g].name; it[g].what = games[g].what; if (best[g]) { char b[11]; int n = 0, k = 5; u32 v = best[g]; memcpy(what[g], "best ", 5); do b[n++] = '0' + v % 10; while (v /= 10); while (n) what[g][k++] = b[--n]; what[g][k] = 0; it[g].what = what[g]; } }
    if ((on = choose("games", it, GAMES, on, "back")) < 0) return;
    run(games[on].name, 0, 0);
  }
}
static void menu_file(const char *name) {
  static const struct item it[] = {{"read", 0}, {"edit", 0}, {"run", "if it is a script"}, {"keep", "copy it to the card"}, {"delete", "here and on the card"}}, sure[] = {{"no", "keep it"}, {"yes", "delete it"}};
  char path[80] = "/root/"; memcpy(path + 6, name, len(name) + 1);
  for (int on = 0; (on = choose(name, it, COUNT(it), on, "back")) >= 0;) {
    if (on == 0) run("view", path, 0); else if (on == 1) run("edit", path, 0); else if (on == 2) run("sh", path, 1); else if (on == 3) run("save", path, 1);
    else if (choose("delete it for good?", sure, 2, 0, "back") == 1) { sys(UNLINKAT, -100, (long)path, 0, 0, 0); board(REMOVE, name, 0); return; }
  }
}
static void menu_files(void) {
  char (*const names)[64] = (void *)shared; static struct item it[62]; u8 *const d = shared + 3840;
  for (int on = 0;;) {
    int n = 0; const long f = sys(OPENAT, -100, (long)"/root", 0200000, 0, 0); long got; it[0].name = "new note"; it[0].what = "write something"; it[1].name = "save all"; it[1].what = "to the card";
    while (f >= 0 && (got = sys(GETDENTS, f, (long)d, 2048, 0, 0)) > 0) for (long o = 0; o < got; o += d[o + 16] | d[o + 17] << 8) { const char *s = (char *)d + o + 19; if (d[o + 18] == 8 && *s != '.' && n < 60 && len(s) < 64) { memcpy(names[n], s, len(s) + 1); it[n + 2].name = names[n]; it[n + 2].what = 0; ++n; } }
    if (f >= 0) sys(CLOSE, f, 0, 0, 0, 0);
    for (int i = 1; i < n; ++i) for (int j = i; j; --j) { const char *a = it[j + 1].name, *b = it[j + 2].name; int k = 0; while (a[k] && a[k] == b[k]) ++k; if ((u8)a[k] <= (u8)b[k]) break; it[j + 1].name = b; it[j + 2].name = a; } // by name
    if (on > n + 1) on = n + 1;
    if ((on = choose("files", it, n + 2, on, "back")) < 0) return;
    if (on == 1) run("save", 0, 1);
    else if (on) menu_file(it[on].name);
    else { char path[] = "/root/note-01.txt"; for (int i = 1; i < 100; ++i) { path[11] = '0' + i / 10; path[12] = '0' + i % 10; const long t = sys(OPENAT, -100, (long)path, 0, 0, 0); if (t < 0) break; sys(CLOSE, t, 0, 0, 0, 0); } run("edit", path, 0); }
  }
}
// Every program Linux has, by name. /etc/programs says what they are; a * there means that it fills the screen.
enum { MOST = 250, NAMES = 16384 };
static void menu_program(const struct item *p) {
  static const struct item it[] = {{"run", "as it is"}, {"add words", "like a file name, then run"}};
  char line[128]; const int full = p->what[-1] == '*';
  for (int on = 0; (on = choose(p->name, it, 2, on, "back")) >= 0;) {
    if (on == 0) { shell(p->name, !full); continue; }
    const int n = len(p->name); memcpy(line, p->name, n); line[n] = ' ';
    end_show(); board(BUTTON, 0, PROGRAM); put("Type the rest, then Enter.\n\n"); ink(12); put(p->name); put("\33[0m "); flush();
    const long got = sys(READ, 0, (long)(line + n + 1), sizeof line - n - 2, 0, 0); line[n + 1 + (got > 0 ? got : 0)] = 0; put("\33[?25l"); flush();
    if (got > 0) shell(line, !full); else begin_show();
  }
}
static void menu_programs(void) {
  static const char *const from[] = {"/bin", "/sbin", "/usr/bin", "/usr/sbin"};
  char *const m = (char *)sys6(MMAP, 0, NAMES + 8192, 3, 0x22, -1, 0); if ((u32)m > 0xfffff000u) return;
  struct item *const it = (struct item *)m, *const part = it + MOST; char *text_ = m + 4096, *const end = m + NAMES; int n = 0;
  // what they are: a name, a tab, and the rest of the line
  char *const about = text_; { const long f = sys(OPENAT, -100, (long)"/etc/programs", 0, 0, 0); long got; while (f >= 0 && (got = sys(READ, f, (long)text_, end - text_ - 4096, 0, 0)) > 0) text_ += got; if (f >= 0) sys(CLOSE, f, 0, 0, 0, 0); *text_++ = 0; }
  char *const about_end = text_;
  for (char *q = about; q < about_end; ++q) if (*q == '\n' || *q == '\t') *q = 0;
  for (int d = 0; d < 4; ++d) {
    const long f = sys(OPENAT, -100, (long)from[d], 0200000, 0, 0); u8 *const e = shared; long got;
    while (f >= 0 && (got = sys(GETDENTS, f, (long)e, 2048, 0, 0)) > 0) for (long o = 0; o < got; o += e[o + 16] | e[o + 17] << 8) {
      const char *s = (char *)e + o + 19; const int l = len(s) + 1; if (*s == '.' || same(s, "init") || same(s, "rice") || n >= MOST || l > 60 || text_ + l + 1 > end) continue;
      *text_++ = 0; memcpy(text_, s, l); it[n].name = text_; it[n].what = text_ + l - 1; text_ += l; // nothing, if it is not in the list
      for (char *q = about; q < about_end;) { char *const w = q + len(q) + 1; if (w >= about_end) break; if (same(q, s)) { it[n].what = *w == '*' ? w + 1 : w; break; } q = w + len(w) + 1; }
      ++n; }
    if (f >= 0) sys(CLOSE, f, 0, 0, 0, 0);
  }
  for (int i = 1; i < n; ++i) for (int j = i; j; --j) { const u8 *a = (const u8 *)it[j - 1].name, *b = (const u8 *)it[j].name; while (*a && *a == *b) ++a, ++b; if (*a <= *b) break; const struct item t = it[j]; it[j] = it[j - 1]; it[j - 1] = t; }
  // First all of them, then a dozen at a time, so that the button gets there too
  char *w = m + NAMES; int parts = 1; static char title[] = "000 programs"; title[0] = '0' + n / 100; title[1] = '0' + n / 10 % 10; title[2] = '0' + n % 10; const char *const head_ = title + (n < 100);
  part[0].name = "all of them"; part[0].what = "PgDn, or a letter, to jump";
  for (int i = 0; i < n; i += 12) { const char *const l = it[i + 11 < n ? i + 11 : n - 1].name; part[parts].name = it[i].name; part[parts++].what = w; memcpy(w, "to ", 3); memcpy(w + 3, l, len(l) + 1); w += len(l) + 4; }
  for (int on = 0; (on = choose(head_, part, parts, on, "back")) >= 0;) {
    const struct item *const a = on ? it + (on - 1) * 12 : it; const int k = !on ? n : n - (on - 1) * 12 < 12 ? n - (on - 1) * 12 : 12;
    for (int o = 0;;) { by_letter = 1; o = choose(on ? "programs" : head_, a, k, o, "back"); by_letter = 0; if (o < 0) break; menu_program(a + o); }
  }
  sys(MUNMAP, (long)m, NAMES + 8192, 0, 0, 0);
}
static void menu_tools(void) {
  static const struct item it[] = {{"calc", "sums"}, {"timer", "counts down"}, {"stopwatch", "counts up"}, {"dice", "six sides"}, {"stats", "the board, right now"}}, t[] = {{"1", "minute"}, {"3", "minutes, an egg"}, {"5", "minutes, tea"}, {"10", "minutes"}, {"25", "minutes, some work"}, {"60", "minutes"}};
  for (int on = 0; (on = choose("tools", it, COUNT(it), on, "back")) >= 0;) {
    if (on == 1) { const int m = choose("timer", t, COUNT(t), 2, "back"); if (m >= 0) run("timer", t[m].name, 0); } else run(it[on].name, 0, on == 3);
  }
}
static void menu_looks(void) {
  static const struct item it[] = {{"theme", "colors and wallpaper"}, {"brightness", "of the screen"}, {"light", "the one on the board"}}, th[] = {{"Tokyo Night", 0}, {"Catppuccin", 0}, {"Gruvbox", 0}, {"Nord", 0}, {"Rice Paddy", 0}}, br[] = {{"low", 0}, {"medium", 0}, {"high", 0}, {"full", 0}}, li[] = {{"red", 0}, {"green", 0}, {"blue", 0}, {"yellow", 0}, {"purple", 0}, {"white", 0}, {"off", 0}};
  static const u8 level[] = {25, 90, 170, 255};
  for (int on = 0; (on = choose("looks", it, COUNT(it), on, "back")) >= 0;) {
    if (on == 0) for (int k = board(THEME, 0, -1); (k = choose("theme", th, THEMES, k, "done")) >= 0;) board(THEME, 0, k);
    if (on == 1) { const int now_ = board(BRIGHTNESS, 0, -1); int k = 0; while (k < 3 && now_ > level[k] + 30) ++k; while ((k = choose("brightness", br, 4, k, "done")) >= 0) board(BRIGHTNESS, 0, level[k]); }
    if (on == 2) for (int k = 0; (k = choose("light", li, COUNT(li), k, "done")) >= 0;) { char *a[1] = {(char *)li[k].name}; light(1, a); }
  }
}
static void menu_system(void) {
  static const struct item it[] = {{"about", "this system"}, {"commands", "what you can type"}, {"programs", "what is running"}, {"card", "files kept there"}, {"space", "how full it is"}, {"messages", "from Linux"}, {"restart", "start again"}}, sure[] = {{"no", "stay"}, {"yes", "restart, losing what is not saved"}};
  for (int on = 0; (on = choose("system", it, COUNT(it), on, "back")) >= 0;) {
    if (on == 0) run("fetch", 0, 1); else if (on == 1) run("commands", 0, 1); else if (on == 2) shell("top", 0); else if (on == 3) run("card", 0, 1); else if (on == 4) run("sh", "/etc/space", 1);
    else if (on == 5) { shell("dmesg > /tmp/messages", 0); run("view", "/tmp/messages", 0); }
    else if (choose("restart Linux?", sure, 2, 0, "back") == 1) { end_show(); sys(REBOOT, 0xfee1dead, 672274793, 0x01234567, 0, 0); }
  }
}
static void menu(char *const *env) {
  static const struct item it[] = {{"shows", "to look at"}, {"games", "to play"}, {"files", "notes and scripts"}, {"tools", "sums, timers, dice"}, {"looks", "theme, brightness, light"}, {"system", "what goes on inside"}, {"programs", "every one there is"}},
    shows[] = {{"donut", "it spins"}, {"blood", "drips and splashes"}, {"rain", "digital"}, {"fire", "warm"}, {"stars", "going past"}, {"pipes", "everywhere"}, {"life", "Conway's game"}, {"clock", "time since boot"}};
  static const struct { void (*what)(int); u32 how, mask[2]; } catch = {interrupted, 0x10000000, {0, 0}}; sys(SIGACTION, 2, (long)&catch, 0, 8, 0);
  menu_env = env; begin_show();
  for (int on = 0; (on = choose("grain", it, COUNT(it), on, "command line")) >= 0;) {
    if (on == 0) list("shows", shows, COUNT(shows)); else if (on == 1) menu_games(); else if (on == 2) menu_files(); else if (on == 3) menu_tools(); else if (on == 4) menu_looks(); else if (on == 5) menu_system(); else menu_programs();
  }
  end_show();
}
