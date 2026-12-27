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
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '../Grain/wallpaper.h'), 'w') as f:
    f.write('// Dusk over rice terraces, 320x172, made by host/wallpaper.py. Each number is a shade the theme turns into a color.\n#pragma once\n#include <stdint.h>\nstatic const uint8_t WALLPAPER[172 * 320] = {\n' + ''.join(','.join(map(str, r)) + ',\n' for r in p) + '};\n')
