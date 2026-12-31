# Reads and writes the "newc" archive that Linux unpacks as its first disk.
def read(b, o):
    out = []; s = o
    while True:
        assert b[o:o+6] == b'070701'
        h = [int(b[o+6+8*k:o+14+8*k], 16) for k in range(13)]
        name = b[o+110:o+110+h[11]-1].decode()
        d = s + (o - s + 110 + h[11] + 3)//4*4
        if name == 'TRAILER!!!': return out, s + (d - s + h[6] + 3)//4*4
        out.append(dict(name=name, mode=h[1], uid=h[2], gid=h[3], rmajor=h[9], rminor=h[10], data=b[d:d+h[6]]))
        o = s + (d - s + h[6] + 3)//4*4
# start is where the archive will be in memory. Files over a page are lined up with the edges of pages,
# so that the copies Linux makes of them are the same, page for page. Small files fill the gaps.
def arrange(files, start):
    size = lambda f: len(write([f])) - len(write([]))
    dirs = [f for f in files if f['mode'] & 0o170000 == 0o040000]; small = [f for f in files if f not in dirs and len(f['data']) <= 4096]
    out = dirs; at = start + sum(map(size, dirs))
    for b in sorted((f for f in files if len(f['data']) > 4096), key=lambda f: -len(f['data'])):
        gap = lambda: -(at + 110 + len(b['name']) + 1) % 4096
        while fit := [f for f in small if size(f) <= gap()]: f = max(fit, key=size); small.remove(f); out.append(f); at += size(f)
        b = dict(b, pad=gap()); out.append(b); at += size(b)
    return out + small
def write(files):
    out = b''
    for i, f in enumerate(files + [dict(name='TRAILER!!!', mode=0, uid=0, gid=0, rmajor=0, rminor=0, data=b'')]):
        n = f['name'].encode() + b'\0' + b'\0' * f.get('pad', 0); d = f['data']
        out += b'070701' + b''.join(b'%08X' % v for v in (i+1, f['mode'], f['uid'], f['gid'], 1, 0, len(d), 0, 0, f['rmajor'], f['rminor'], len(n), 0)) + n
        out += b'\0' * (-len(out) % 4) + d; out += b'\0' * (-len(out) % 4)
    return out
