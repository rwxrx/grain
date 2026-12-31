# Draws the wallpaper: dusk over rice terraces. Each pixel is a shade; the theme decides the colors.
import math, os, random
W, H = 320, 172; random.seed(11); p = [[0] * W for _ in range(H)]
def ridge(x, base, a, f, ph): return base + a * (.6 * math.sin(x * f + ph) + .3 * math.sin(x * f * 2.3 + ph * 2) + .12 * math.sin(x * f * 5.1 + ph * 3))
stars = {(random.randrange(W), random.randrange(90)): random.random() for _ in range(70)}
for y in range(H):
    for x in range(W):
        v = min(79, int(y / 135 * 79 + random.random()))              # sky, 0 to 79
        d = math.hypot(x - 236, y - 50); glow = (1 - (d - 17) / 43) ** 2 * 30
        if d < 17: v = 127 - int(max(0, (x - 236) * .35 + (y - 50) * .35))  # moon
        elif d < 60: v = 80 + int(glow * (1 - y / 200)) if glow > 1.5 else v
        elif (x, y) in stars: v = 255 if stars[x, y] > .7 else 254
        for k, r in enumerate([(98, 13, .021, 1.0), (114, 11, .028, 3.2), (131, 9, .019, 5.1)]):
            top = ridge(x, *r)
            if y >= top: v = 128 + k * 16 + min(15, int((y - top) * .55))  # three ranges of hills
        top = ridge(x, 146, 5, .015, .4)
        if y >= top:                                                  # terraces with bright water edges
            step = (y - top + 4 * math.sin(x * .05 + (y - top) * .03)) % 6
            v = 240 + min(13, int((y - top) * .5)) if step < 1.1 else 176 + min(47, int((y - top) * 1.1))
        p[y][x] = v
# Packed eight dots at a time: the lowest shade among them, and 2 bits for how much each dot is above it. Where that is not
# enough, the first byte is ODD, which no dot has, and the other two say which entry of WALL_ODD has the eight shades.
ODD = max(set(range(256)) - {v for r in p for v in r})
odd, out = [], []
for r in p:
    for x in range(0, 320, 8):
        e = r[x:x+8]; low = min(e)
        if max(e) - low < 4: bits = sum((v - low) << 2 * k for k, v in enumerate(e))
        else:
            if e not in odd: odd.append(e)
            bits = odd.index(e); low = ODD
        out += [low, bits & 255, bits >> 8]
def lines(a, n): return ''.join(','.join(map(str, a[i:i+n])) + ',\n' for i in range(0, len(a), n))
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '../Grain/wallpaper.h'), 'w') as f:
    f.write('''// Dusk over rice terraces, 320x172, made and packed by host/wallpaper.py. Each dot is a shade the theme turns into a color.
#pragma once
#include <stdint.h>
static const uint8_t WALL_ODD[][8] = {
%s};
static const uint8_t WALL[172 * 40 * 3] = {
%s};
// Unpacks the dots of row y from x0 up to x1, and maybe a few around them. out begins at the left edge of the screen.
static inline void wallRow(int y, int x0, int x1, uint8_t *out) {
  const uint8_t *q = WALL + (y * 40 + x0 / 8) * 3; out += x0 & ~7;
  for (int x = x0 & ~7; x < x1; x += 8, q += 3, out += 8) {
    const uint32_t v = q[0], b = q[1] | q[2] << 8; if (v == %d) { for (int k = 0; k < 8; ++k) out[k] = WALL_ODD[b][k]; continue; }
    out[0] = v + (b & 3); out[1] = v + (b >> 2 & 3); out[2] = v + (b >> 4 & 3); out[3] = v + (b >> 6 & 3); out[4] = v + (b >> 8 & 3); out[5] = v + (b >> 10 & 3); out[6] = v + (b >> 12 & 3); out[7] = v + (b >> 14);
  }
}
''' % (''.join('{' + ','.join(map(str, e)) + '},\n' for e in odd), lines(out, 120), ODD))
print(len(odd), 'odd ones;', len(out) + 8 * len(odd), 'bytes')
