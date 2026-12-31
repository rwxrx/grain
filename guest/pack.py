# Turns the Linux image into C source: the kernel as it is, so it can run from flash, and the rest
# squeezed page by page, unpacked when Linux first touches each page.
import zlib, os, struct
here = os.path.dirname(os.path.abspath(__file__)); b = open(here + '/../linux/Image.grain', 'rb').read(); P = 4096
raw = b.find(b'070701') // P; pages = (len(b) + P - 1) // P; b = b.ljust(pages * P, b'\0')
z = b''; index = []
for p in range(raw, pages):
    index.append(len(z)); d = b[p*P:p*P+P]
    if any(d): c = zlib.compressobj(9, zlib.DEFLATED, -15, 9); z += c.compress(d) + c.flush()
index.append(len(z)); z += b'\0' * (-len(z) % 4)
def prints(d): # the same fingerprints as squeeze.h; two pages differ if these do
    a, b = 0x811c9dc5, 7
    for w in struct.unpack('<1024I', d): a = (a ^ w) * 0x01000193 & 0xffffffff; a ^= a >> 15; b = ((b << 5 | b >> 27) + w) & 0xffffffff
    return '{0x%x,0x%x}' % (a, b)
def words(d): return ',\n'.join(','.join('0x%x' % w for w in struct.unpack_from('<16I', d.ljust((len(d)+63)//64*64, b'\0'), o)) for o in range(0, len(d), 64))
with open(here + '/../Grain/kernel.c', 'w') as f:
    f.write('// Made by guest/pack.py from the Linux image.\n#include "kernel.h"\n')
    f.write('const uint32_t KERNEL[KERNEL_PAGES * 1024] = {\n' + words(b[:raw*P]) + '};\nconst uint32_t REST_AT[REST_PAGES + 1] = {' + ','.join(map(str, index)) + '};\nconst uint32_t REST[] = {\n' + words(z) + '};\nconst uint32_t PRINTS[REST_PAGES][2] = {' + ','.join(prints(b[p*P:p*P+P]) for p in range(raw, pages)) + '};\n')
open(here + '/../Grain/kernel.h', 'w').write('''// Made by guest/pack.py from the Linux image.
#pragma once
#include <stdint.h>
#define KERNEL_PAGES %d
#define REST_PAGES %d
#ifdef __cplusplus
extern "C" {
#endif
extern const uint32_t KERNEL[KERNEL_PAGES * 1024], REST_AT[REST_PAGES + 1], REST[], PRINTS[REST_PAGES][2];
#ifdef __cplusplus
}
#endif
''' % (raw, pages - raw))
print('kernel', raw * P, 'bytes; rest', (pages - raw) * P, 'squeezed to', len(z))
