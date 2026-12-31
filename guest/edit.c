// SPDX-License-Identifier: MIT
// Grain's text editor. The text is one long row of bytes, with 10 at the end of each line. This part turns keys into
// changes and draws the page; rice.c reads the keys and the files.
typedef unsigned char u8; typedef unsigned int u32; typedef int i32;
enum { WIDE = 43, HIGH = 17,
  // What is kept between keys, in s:
  LENGTH, // of the text
  CURSOR, TOP, // where they are in the text: the cursor, and the start of the top line
  SIDE,  // how far the page is moved sideways
  CHANGED,
  AIM,   // the column that up and down aim for, or -1: where the cursor is
  STATE, NUMBER, // how far into an arrow key's code we are, and its number
  X, Y, LINE }; // the cursor on the screen, and the number of its line
#define s(n) s[(n) - LENGTH]

static int line_start(const u8 *text, int i) { while (i > 0 && text[i - 1] != 10) --i; return i; }
static int line_end(const u8 *text, int length, int i) { while (i < length && text[i] != 10) ++i; return i; }
// The column after a character: a tab goes on to the next multiple of 4.
static int after(int column, int c) { return c == 9 ? (column | 3) + 1 : column + 1; }
static int column_of(const u8 *text, int from, int to) { int column = 0; for (; from < to; ++from) column = after(column, text[from]); return column; }

static void go_lines(const u8 *text, i32 *s, int by) {
  int line = line_start(text, s(CURSOR)); if (s(AIM) < 0) s(AIM) = column_of(text, line, s(CURSOR));
  for (; by < 0 && line > 0; ++by) line = line_start(text, line - 1);
  for (; by > 0; --by) { const int end = line_end(text, s(LENGTH), line); if (end >= s(LENGTH)) break; line = end + 1; }
  // On that line, as near to the wanted column as it goes
  for (int column = 0; line < s(LENGTH) && text[line] != 10 && (column = after(column, text[line])) <= s(AIM);) ++line;
  s(CURSOR) = line;
}
static void insert(u8 *text, int room, i32 *s, int c) {
  if (s(LENGTH) >= room) return;
  for (int i = s(LENGTH)++; i > s(CURSOR); --i) text[i] = text[i - 1];
  text[s(CURSOR)++] = c; s(CHANGED) = 1;
}
static void take_out(u8 *text, i32 *s, int i) {
  if (i < 0 || i >= s(LENGTH)) return;
  --s(LENGTH); for (int k = i; k < s(LENGTH); ++k) text[k] = text[k + 1];
  s(CURSOR) = i; s(CHANGED) = 1;
}
static void move_key(u8 *text, i32 *s, int c) {
  const int cursor = s(CURSOR), number = c == '~' ? s(NUMBER) : 0;
  if (c == 'A' || c == 'B') { go_lines(text, s, c == 'A' ? -1 : 1); return; }
  if (number == 5 || number == 6) { go_lines(text, s, number == 5 ? -16 : 16); return; }
  s(AIM) = -1;
  if (c == 'C' && cursor < s(LENGTH)) ++s(CURSOR);
  if (c == 'D' && cursor > 0) --s(CURSOR);
  if (c == 'H' || number == 1 || number == 7) s(CURSOR) = line_start(text, cursor);
  if (c == 'F' || number == 4 || number == 8) s(CURSOR) = line_end(text, s(LENGTH), cursor);
  if (number == 3) take_out(text, s, cursor);
}

// One byte from the keyboard. Returns 1 to save and 2 to leave.
u32 edit_key(u8 *text, u32 room, i32 *s, u32 key) {
  const int c = key & 255;
  if (s(STATE) == 1) { s(STATE) = c == '[' || c == 'O' ? 2 : 0; s(NUMBER) = 0; return 0; }
  if (s(STATE) == 2) {
    if (c >= '0' && c <= '9') { s(NUMBER) = (s(NUMBER) * 10 + c - '0') & 255; return 0; }
    if (c != ';') { s(STATE) = 0; move_key(text, s, c); }
    return 0;
  }
  if (c == 27) { s(STATE) = 1; return 0; }
  if (c == 19) return 1; // Ctrl-S
  if (c == 24) return 2; // Ctrl-X
  s(AIM) = -1;
  if (c == 8 || c == 127) take_out(text, s, s(CURSOR) - 1);
  else if (c == 13) insert(text, room, s, 10);
  else if (c == 9 || c == 10 || c >= 32) insert(text, room, s, c);
  return 0;
}

// Draws the page around the cursor: 43 by 17, two bytes for each place, the character and its color.
void edit_draw(const u8 *text, i32 *s, u8 *page) {
  const int length = s(LENGTH), line = line_start(text, s(CURSOR)); int top = s(TOP), row = 0, side = s(SIDE);
  if (top > length || line < top) top = line;
  top = line_start(text, top);
  for (int i = top; i < line; ++i) row += text[i] == 10; // how far down the cursor's line is
  for (; row > HIGH - 1; --row) top = line_end(text, length, top) + 1; // past the last row, the page moves down
  const int column = column_of(text, line, s(CURSOR));
  if (column < side || column > side + 41) side = column > 41 ? column - 30 : 0;
  s(TOP) = top; s(SIDE) = side; s(X) = column - side; s(Y) = row;
  for (int k = 0; k < WIDE * HIGH; ++k) { page[k * 2] = ' '; page[k * 2 + 1] = 15; }
  for (int i = top, x = 0, y = 0, note = 0; i < length && y < HIGH; ++i) {
    const int c = text[i]; if (c == 10) { ++y; x = note = 0; continue; }
    if (c == '#' && !x) note = 1; // a line that starts with # is a note
    const int at = x - side; if (at >= 0 && at < WIDE && c != 9) { u8 *p = page + (y * WIDE + at) * 2; p[0] = c >= 32 && c < 127 ? c : '?'; p[1] = note ? 8 : 15; }
    x = after(x, c);
  }
  s(LINE) = 1; for (int i = 0; i < line; ++i) s(LINE) += text[i] == 10;
}
