# Turns the Linux image into C source: the kernel as it is, so it can run from flash, and the rest page by
# page. The pages that programs use most are also left as they are, and used straight from flash. The
# others are squeezed, and unpacked each time they are needed.
import zlib, os, struct
here = os.path.dirname(os.path.abspath(__file__)); b = open(here + '/../linux/Image.grain', 'rb').read(); P = 4096
# How often each page is needed, from host/run with "count" at the end. Plain pages are chosen by the time
# they save for the flash they take, until ROOM is used up.
ROOM = 253952; count = [int(n) for n in open(here + '/pages.txt').read().split()]
raw = b.find(b'070701') // P; pages = (len(b) + P - 1) // P; b = b.ljust(pages * P, b'\0')
z = b''; index = []; plain = b''; place = [255] * (pages - raw)
def squeeze(d): c = zlib.compressobj(9, zlib.DEFLATED, -15, 9); return c.compress(d) + c.flush()
size = [len(squeeze(b[p*P:p*P+P])) for p in range(raw, pages)]; left = ROOM
for i in sorted(range(min(len(size), len(count))), key=lambda i: -count[i] / (P - size[i])):
    if count[i] > 4 and P - size[i] <= left and any(b[(raw+i)*P:(raw+i)*P+P]) and len(plain) < 254 * P: left -= P - size[i]; place[i] = len(plain) // P; plain += b[(raw+i)*P:(raw+i)*P+P]
for p in range(raw, pages):
    index.append(len(z)); d = b[p*P:p*P+P]
    if any(d) and place[p-raw] == 255: z += squeeze(d)
index.append(len(z)); z += b'\0' * (-len(z) % 4)
def prints(d): # the same fingerprints as squeeze.h; two pages differ if these do
    a, b = 0x811c9dc5, 7
    for w in struct.unpack('<1024I', d): a = (a ^ w) * 0x01000193 & 0xffffffff; a ^= a >> 15; b = ((b << 5 | b >> 27) + w) & 0xffffffff
    return '{0x%x,0x%x}' % (a, b)
def words(d): return ',\n'.join(','.join('0x%x' % w for w in struct.unpack_from('<16I', d.ljust((len(d)+63)//64*64, b'\0'), o)) for o in range(0, len(d), 64))
with open(here + '/../Grain/kernel.c', 'w') as f:
    f.write('// Made by guest/pack.py from the Linux image.\n#include "kernel.h"\n')
    f.write('const uint32_t KERNEL[KERNEL_PAGES * 1024] = {\n' + words(b[:raw*P]) + '};\nconst uint32_t REST_AT[REST_PAGES + 1] = {' + ','.join(map(str, index)) + '};\nconst uint32_t REST[] = {\n' + words(z) + '};\nconst uint32_t PLAIN[PLAIN_PAGES * 1024] = {\n' + words(plain) + '};\nconst uint8_t PLAIN_AT[REST_PAGES] = {' + ','.join(map(str, place)) + '};\nconst uint32_t PRINTS[REST_PAGES][2] = {' + ','.join(prints(b[p*P:p*P+P]) for p in range(raw, pages)) + '};\n')
open(here + '/../Grain/kernel.h', 'w').write('''// Made by guest/pack.py from the Linux image.
#pragma once
#include <stdint.h>
#define KERNEL_PAGES %d
#define REST_PAGES %d
#define PLAIN_PAGES %d
#ifdef __cplusplus
extern "C" {
#endif
extern const uint32_t KERNEL[KERNEL_PAGES * 1024], REST_AT[REST_PAGES + 1], REST[], PLAIN[PLAIN_PAGES * 1024], PRINTS[REST_PAGES][2];
extern const uint8_t PLAIN_AT[REST_PAGES]; // which page of PLAIN, or 255
#ifdef __cplusplus
}
#endif
''' % (raw, pages - raw, len(plain) // P))
print('kernel', raw * P, 'bytes; rest', (pages - raw) * P, 'squeezed to', len(z), 'and', len(plain), 'plain')
