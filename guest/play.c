// SPDX-License-Identifier: MIT
// Grain's games. more.h reads the keys, keeps the time and the best scores; what happens in a game and how it
// looks is here. Each call is one step: a key goes in, and the page is drawn again.
// What is kept between steps, in s:
//   0 whether the game has begun, 1 the score, 2 to 9 differ for each game, 16 and up the playing field
// The page is 43 by 17, two bytes for each place: the character and its color.
// Keys: 0 none, 1 up, 2 down, 3 left, 4 right, 5 the board's button or the space bar.
typedef unsigned char u8; typedef unsigned int u32; typedef int i32;
enum { WIDE = 43, HIGH = 17, PLACES = WIDE * HIGH, FIELD = 16 };

static void dot(u8 *page, int x, int y, int c, int ink) { if ((u32)x < WIDE && (u32)y < HIGH) { u8 *p = page + (y * WIDE + x) * 2; p[0] = c; p[1] = ink; } }
static void number(u8 *page, int right, int y, int v, int ink) { do dot(page, right--, y, '0' + v % 10, ink); while (v /= 10); }
// A number from 0 up to n - 1. k gives a different one from the same luck.
static int pick(u32 luck, u32 k, u32 n) { return ((luck + k * 40503u) * 2654435761u >> 12) % n; }

// ---- snake: 2 the way it goes, 3 its length, 4 where the food is, 16 and up its places, head first
static void snake_food(i32 *s, u32 luck) {
  int place = pick(luck, 1, PLACES);
  for (int tries = 0; tries < PLACES; ++tries) {
    int taken = 0; for (int i = 0; i < s[3]; ++i) taken |= s[FIELD + i] == place;
    if (!taken) break;
    place = (place + 1) % PLACES;
  }
  s[4] = place;
}
static u32 snake(i32 *s, u8 *page, int key, u32 luck) {
  if (!s[0]) { s[0] = 1; s[2] = s[3] = 4; for (int k = 0; k < 4; ++k) s[FIELD + k] = 8 * WIDE + 12 - k; snake_food(s, luck); }
  int way = s[2];
  if (key == 5) { static const u8 right[5] = {1, 4, 3, 1, 2}; way = right[way]; }
  if (key == 1 && way != 2) way = 1;
  if (key == 2 && way != 1) way = 2;
  if (key == 3 && way != 4) way = 3;
  if (key == 4 && way != 3) way = 4;
  s[2] = way;
  // The edges are joined: out on one side is in on the other.
  int x = s[FIELD] % WIDE, y = s[FIELD] / WIDE;
  if (way == 1) y = (y + HIGH - 1) % HIGH; else if (way == 2) y = (y + 1) % HIGH; else if (way == 3) x = (x + WIDE - 1) % WIDE; else x = (x + 1) % WIDE;
  const int head = y * WIDE + x, ate = head == s[4]; int size = s[3]; u32 over = 0;
  for (int i = 0; i < size - 1; ++i) if (s[FIELD + i] == head) over = 1;
  if (ate) { ++s[1]; if (size < 400) ++size; s[3] = size; }
  for (int i = size - 1; i > 0; --i) s[FIELD + i] = s[FIELD + i - 1];
  s[FIELD] = head; if (ate) snake_food(s, luck);
  dot(page, s[4] % WIDE, s[4] / WIDE, '*', 9);
  for (int i = size - 1; i >= 0; --i) dot(page, s[FIELD + i] % WIDE, s[FIELD + i] / WIDE, i ? 'o' : '@', i ? 31 - i * 12 / size : 15);
  return over;
}

// ---- hop: 2 height in sixteenths, 3 speed up, 4 steps until the next fence, 5 steps so far, 6 the height of a second
// column, 16 and up how high the fence in each column is
static u32 hop(i32 *s, u8 *page, int key, u32 luck) {
  if (!s[0]) { s[0] = 1; s[4] = 10; }
  const int steps = ++s[5]; int high = s[2], speed = s[3];
  if (!high && (key == 1 || key == 5)) speed = 28;
  high += speed; speed -= 4; if (high <= 0) high = speed = 0;
  s[2] = high; s[3] = speed;
  const int behind = s[21]; for (int i = 16; i < 58; ++i) s[i] = s[i + 1];
  if (behind > 0 && !s[21]) ++s[1];
  int wait = s[4] - 1, tall = 0;
  if (wait <= 0) {
    tall = 1 + pick(luck, 2, 3);
    if (!wait && !pick(luck, 3, 3)) s[6] = tall; // sometimes two columns side by side
    else { const int near = 34 - s[1] / 3; wait = (near < 20 ? 20 : near) + pick(luck, 4, 16); if (s[6]) { tall = s[6]; s[6] = 0; } }
  }
  s[4] = wait; s[58] = tall;
  for (int x = 0; x < WIDE; ++x) {
    const int cloud = (x + steps / 6) % 19;
    dot(page, x, 14, '=', 20 + x / 5); dot(page, x, 15, (x + steps) % 7 ? ' ' : '.', 8); dot(page, x, 2 + cloud % 4, cloud < 2 ? '~' : ' ', 8);
    for (int t = s[16 + x]; t > 0; --t) dot(page, x, 14 - t, '#', 10);
  }
  const int up = (high + 8) / 16, row = 13 - up;
  dot(page, 6, row, high > 0 ? 'V' : steps % 6 < 3 ? 'A' : 'H', 11); dot(page, 6, row - 1, 'o', 15);
  return s[22] > 0 && up < s[22];
}

// ---- 2048: 16 to 31 the tiles, as powers of 2
static void new_tile(i32 *s, u32 luck) {
  int at = pick(luck, 5, 16);
  for (int k = 0; k < 16; ++k, at = (at + 7) & 15) if (!s[FIELD + at]) { s[FIELD + at] = pick(luck, 6, 10) ? 1 : 2; return; }
}
// Where the k-th tile of a row is, counted from the side that the tiles slide to.
static i32 *tile(i32 *s, int way, int row, int k) { return s + FIELD + (way == 1 ? k * 4 + row : way == 2 ? (3 - k) * 4 + row : way == 3 ? row * 4 + k : row * 4 + 3 - k); }
static int slide(i32 *s, int way) {
  int moved = 0;
  for (int row = 0; row < 4; ++row) for (int k = 0, to = 0, last = 0; k < 4; ++k) {
    i32 *const from = tile(s, way, row, k); const int v = *from; if (!v) continue;
    *from = 0;
    if (v == last) { *tile(s, way, row, to - 1) = v + 1; s[1] += 2 << v; last = 0; moved = 1; }
    else { *tile(s, way, row, to) = v; if (to != k) moved = 1; last = v; ++to; }
  }
  return moved;
}
static u32 stuck(const i32 *s) {
  for (int i = 0; i < 16; ++i) { const int v = s[FIELD + i]; if (!v || (i % 4 < 3 && s[FIELD + 1 + i] == v) || (i < 12 && s[FIELD + 4 + i] == v)) return 0; }
  return 1;
}
static u32 tiles(i32 *s, u8 *page, int key, u32 luck) {
  if (!s[0]) { s[0] = 1; new_tile(s, luck); new_tile(s, luck * 5 + 1); }
  if (key >= 1 && key <= 4 && slide(s, key)) new_tile(s, luck);
  for (int i = 0; i < 16; ++i) {
    const int x = 1 + i % 4 * 10, y = i / 4 * 4, v = s[FIELD + i], ink = !v ? 8 : v > 14 ? 15 : 17 + v;
    for (int k = 1; k < 10; ++k) { dot(page, x + k, y, '-', ink); dot(page, x + k, y + 4, '-', ink); }
    for (int k = 1; k < 4; ++k) { dot(page, x, y + k, '|', 8); dot(page, x + 10, y + k, '|', 8); }
    if (v) { const int n = 1 << v; number(page, x + (n > 9999 ? 7 : n > 99 ? 6 : 5), y + 2, n, ink); }
  }
  return stuck(s);
}

// ---- blocks: 2 the piece, 3 how it is turned, 4 and 5 where it is, 6 steps since it fell, 7 the next piece,
// 8 rows filled, 16 and up the well, 10 by 17
static const unsigned short SHAPE[7][4] = { // four rows of four places each
  {0x0F00, 0x2222, 0x00F0, 0x4444}, {0x6600, 0x6600, 0x6600, 0x6600}, {0x4E00, 0x4640, 0x0E40, 0x4C40}, {0x6C00, 0x4620, 0x06C0, 0x8C40},
  {0xC600, 0x2640, 0x0C60, 0x4C80}, {0x8E00, 0x6440, 0x0E20, 0x44C0}, {0x2E00, 0x4460, 0x0E80, 0xC440}};
static int in(int piece, int turn, int i) { return SHAPE[piece][turn] >> (15 - i) & 1; }
static int fits(const i32 *s, int turn, int x, int y) {
  for (int i = 0; i < 16; ++i) if (in(s[2], turn, i)) { const int a = x + i % 4, b = y + i / 4; if (a < 0 || a > 9 || b > 16 || (b >= 0 && s[FIELD + b * 10 + a])) return 0; }
  return 1;
}
// The piece stays where it is. Full rows go, and the next piece comes. True if there is no room for it.
static u32 settle(i32 *s, u32 luck) {
  static const u8 worth[5] = {1, 10, 30, 50, 80}; int gone = 0;
  for (int i = 0; i < 16; ++i) { const int b = s[5] + i / 4; if (in(s[2], s[3], i) && b >= 0) s[FIELD + b * 10 + s[4] + i % 4] = 1 + s[2]; }
  for (int row = HIGH - 1; row >= 0;) {
    int full = 1; for (int i = 0; i < 10; ++i) if (!s[FIELD + row * 10 + i]) full = 0;
    if (!full) { --row; continue; }
    ++gone; for (int i = row * 10 + 9; i >= 0; --i) s[FIELD + i] = i >= 10 ? s[FIELD + i - 10] : 0;
  }
  s[8] += gone; s[1] += worth[gone < 4 ? gone : 4]; s[2] = s[7]; s[7] = pick(luck, 7, 7); s[3] = 0; s[4] = 3; s[5] = -1;
  return !fits(s, 0, 3, -1);
}
static void block(u8 *page, int x, int y, int piece) { dot(page, x, y, '[', 9 + piece % 6); dot(page, x + 1, y, ']', 9 + piece % 6); }
static u32 blocks(i32 *s, u8 *page, int key, u32 luck) {
  if (!s[0]) { s[0] = 1; s[2] = pick(luck, 8, 7); s[7] = pick(luck, 9, 7); s[4] = 3; s[5] = -1; }
  int x = s[4], y = s[5], turn = s[3]; u32 over = 0;
  if (key == 3 && fits(s, turn, x - 1, y)) --x;
  if (key == 4 && fits(s, turn, x + 1, y)) ++x;
  if (key == 1) { // against a wall, a turn may push the piece one place aside
    const int t = (turn + 1) & 3; if (fits(s, t, x, y)) turn = t; else if (fits(s, t, x - 1, y)) turn = t, --x; else if (fits(s, t, x + 1, y)) turn = t, ++x;
  }
  int slow = 11 - s[8] / 5; if (slow < 2) slow = 2;
  int fall = ++s[6] >= slow || key == 2;
  if (key == 5) { while (fits(s, turn, x, y + 1)) ++y; fall = 1; }
  s[3] = turn; s[4] = x; s[5] = y;
  if (fall) { s[6] = 0; if (fits(s, turn, x, y + 1)) ++s[5]; else over = settle(s, luck); }
  for (int i = 0; i < 170; ++i) if (s[FIELD + i]) block(page, 4 + i % 10 * 2, i / 10, s[FIELD + i] - 1); else dot(page, 5 + i % 10 * 2, i / 10, '.', 8);
  for (int i = 0; i < HIGH; ++i) { dot(page, 3, i, '|', 20 + i / 2); dot(page, 24, i, '|', 20 + i / 2); }
  for (int i = 0; i < 16; ++i) { if (in(s[2], s[3], i)) block(page, 4 + (s[4] + i % 4) * 2, s[5] + i / 4, s[2]); if (in(s[7], 0, i)) block(page, 30 + i % 4 * 2, 3 + i / 4, s[7]); }
  number(page, 36, 9, s[8], 15); return over;
}

// One step of a game: 0 snake, 1 hop, 2 the one with the numbers, 3 blocks. s has room for 512 numbers, all 0 to
// begin with. Returns 1 when the game is over.
u32 play_step(u32 game, i32 *s, u8 *page, u32 key, u32 luck) {
  static u32 (*const all[4])(i32 *, u8 *, int, u32) = {snake, hop, tiles, blocks};
  for (int k = 0; k < PLACES; ++k) { page[k * 2] = ' '; page[k * 2 + 1] = 15; }
  return all[game & 3](s, page, key & 7, luck);
}
