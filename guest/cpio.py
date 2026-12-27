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
def write(files):
    out = b''
    for i, f in enumerate(files + [dict(name='TRAILER!!!', mode=0, uid=0, gid=0, rmajor=0, rminor=0, data=b'')]):
        n = f['name'].encode() + b'\0'; d = f['data']
        out += b'070701' + b''.join(b'%08X' % v for v in (i+1, f['mode'], f['uid'], f['gid'], 1, 0, len(d), 0, 0, f['rmajor'], f['rminor'], len(n), 0)) + n
        out += b'\0' * (-len(out) % 4) + d; out += b'\0' * (-len(out) % 4)
    return out
