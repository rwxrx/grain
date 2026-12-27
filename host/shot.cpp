// Draws the desktop to a picture from saved terminal text.  shot text out.ppm theme
#include "../Grain/desk.h"
#include <cstdio>
#include <cstdlib>
#include <cmath>
static Desk d;
int main(int ac, char **av) { d.theme(atoi(av[3])); d.term.begin(); FILE *f = fopen(av[1], "rb"); int c; char last = 0; while ((c = fgetc(f)) != EOF) { if (c == '\n' && last != '\r') d.term.put('\r'); d.term.put(c); last = c; } fclose(f);
  strcpy(d.left, "grain"); strcpy(d.middle, "0:42"); strcpy(d.right, "3.1 mips  2.4M"); d.light = 1;
  for (int i = 0; i < 2048; ++i) d.map[i] = i < 340 ? (i * 37 % 256) : i < 1300 ? ((i / 9) * 91 % 7 > 2 ? (i * 53 % 200) : 0) : i > 1900 ? 120 : 0; for (int i = 0; i < 34; ++i) d.speed[i] = 34 + 18 * sin(i * .4) * cos(i * .13);
  static uint16_t p[320 * 172], b[258 * 8]; d.draw(0, 0, 320, 172, p);
  for (int r = 0; r < 18; ++r) { d.drawText(r, 0, 43, b); for (int j = 0; j < 8; ++j) memcpy(p + (Desk::TY + r * 8 + j) * 320 + Desk::TX, b + j * 258, 516); }
  f = fopen(av[2], "wb"); fprintf(f, "P6 320 172 255\n"); for (uint16_t v : p) { v = v >> 8 | v << 8; fputc((v >> 11) * 255 / 31, f); fputc((v >> 5 & 63) * 255 / 63, f); fputc((v & 31) * 255 / 31, f); } fclose(f); }
