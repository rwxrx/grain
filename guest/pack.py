# Turns the Linux image into C source, page by page. The pages that are used most are left as they are, and run or
# read straight from flash. The others are squeezed, and unpacked each time they are needed.
import zlib, os, struct
here = os.path.dirname(os.path.abspath(__file__)); b = open(here + '/../linux/Image.grain', 'rb').read(); P = 4096
# How often each page is needed: made by host/count.sh. Plain pages are chosen by the time they save for the
# flash they take, until ROOM is used up. More ROOM is faster, less is smaller.
ROOM = 760000; count = [int(n) for n in open(here + '/pages.txt').read().split()]
raw = b.find(b'070701') // P; pages = (len(b) + P - 1) // P; b = b.ljust(pages * P, b'\0'); page = [b[p*P:p*P+P] for p in range(pages)]
assert len(count) >= pages, 'run host/count.sh'
def squeeze(d): c = zlib.compressobj(9, zlib.DEFLATED, -15, 9); return c.compress(d) + c.flush()
small = [squeeze(d) if any(d) else b'' for d in page]; NONE = 65535; place = [NONE] * pages; plain = []; left = ROOM
for p in sorted(range(pages), key=lambda p: (-count[p] / (P - len(small[p])), p)):
    if count[p] and small[p] and P - len(small[p]) <= left: left -= P - len(small[p]); plain.append(p)
plain.sort()
for i, p in enumerate(plain): place[p] = i
z = b''; index = []
for p in range(pages):
    index.append(len(z))
    if place[p] == NONE: z += small[p]
index.append(len(z)); z += b'\0' * (-len(z) % 4)
def prints(d): # the same fingerprints as squeeze.h; two pages differ if these do
    a, b = 0x811c9dc5, 7
    for w in struct.unpack('<1024I', d): a = (a ^ w) * 0x01000193 & 0xffffffff; a ^= a >> 15; b = ((b << 5 | b >> 27) + w) & 0xffffffff
    return '{0x%x,0x%x}' % (a, b)
def words(d): return ',\n'.join(','.join('0x%x' % w for w in struct.unpack_from('<16I', d.ljust((len(d)+63)//64*64, b'\0'), o)) for o in range(0, len(d), 64))
with open(here + '/../Grain/kernel.c', 'w') as f:
    f.write('// Made by guest/pack.py from the Linux image.\n#include "kernel.h"\n')
    f.write('const uint32_t PLAIN[PLAIN_PAGES * 1024] = {\n' + words(b''.join(page[p] for p in plain)) + '};\nconst uint16_t PLAIN_AT[IMAGE_PAGES] = {' + ','.join(map(str, place)) + '};\nconst uint32_t SMALL_AT[IMAGE_PAGES + 1] = {' + ','.join(map(str, index)) + '};\nconst uint32_t SMALL[] = {\n' + words(z) + '};\nconst uint32_t PRINTS[IMAGE_PAGES - KERNEL_PAGES][2] = {' + ','.join(map(prints, page[raw:])) + '};\n')
open(here + '/../Grain/kernel.h', 'w').write('''// Made by guest/pack.py from the Linux image.
#pragma once
#include <stdint.h>
#define KERNEL_PAGES %d // the first disk comes after these
#define IMAGE_PAGES %d
#define PLAIN_PAGES %d
#ifdef __cplusplus
extern "C" {
#endif
extern const uint32_t PLAIN[PLAIN_PAGES * 1024], SMALL_AT[IMAGE_PAGES + 1], SMALL[], PRINTS[IMAGE_PAGES - KERNEL_PAGES][2];
extern const uint16_t PLAIN_AT[IMAGE_PAGES]; // which page of PLAIN, or 65535 if it is in SMALL
#ifdef __cplusplus
}
#endif
''' % (raw, pages, len(plain)))
print(len(plain), 'pages as they are,', len(plain) * P, 'bytes;', pages - len(plain), 'squeezed or empty,', len(z), 'bytes')
