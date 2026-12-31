# Builds rice.c and puts it, with a themed setup, into the Linux image in place of its demo programs.
import subprocess, struct, sys, os, glob, tempfile
here = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, here); import cpio
gcc = os.environ.get('RISCV_GCC') or (sorted(glob.glob(os.path.expanduser('~/.arduino15/packages/esp32/tools/esp-rv32/*/bin/riscv32-esp-elf-gcc'))) or sys.exit('Install the esp32 Arduino core, or set RISCV_GCC to a riscv32-esp-elf-gcc'))[-1]
tmp = tempfile.mkdtemp(); elf, raw = tmp + '/rice.elf', tmp + '/rice.raw'
open(tmp + '/rice.ld', 'w').write('SECTIONS { . = 0x40; .all : { *(.text.start) *(.text*) *(.rodata*) *(.srodata*) *(.data*) *(.sdata*) *(.bss*) *(.sbss*) *(COMMON) . = ALIGN(32); } /DISCARD/ : { *(.comment) *(.note*) *(.riscv*) *(.eh_frame*) } }')
subprocess.check_call([gcc, '-Os', '-Wall', '-march=rv32ima_zicsr', '-mabi=ilp32', '-mcmodel=medany', '-fPIE', '-ffreestanding', '-fno-builtin', '-fno-jump-tables', '-fno-stack-protector', '-msmall-data-limit=0', '-nostdlib', '-static', '-Wl,--no-relax', '-Wl,-q', '-Wl,-T,' + tmp + '/rice.ld', '-o', elf, here + '/rice.c', here + '/liquid.S'])
subprocess.check_call([gcc.replace('-gcc', '-objcopy'), '-O', 'binary', '--set-section-flags', '.all=alloc,load,contents', elf, raw])
code = open(raw, 'rb').read(); n = 0x40 + len(code); n += -n % 32; code = code.ljust(n - 0x40, b'\0')
# Words that hold an address: Linux adds where it put the program. Its table wants both big-endian.
rel = subprocess.run([gcc.replace('-gcc', '-readelf'), '-rW', elf], capture_output=True, text=True, check=True).stdout
assert 'GOT' not in rel; at = []; part = ''
for l in rel.splitlines():
    if l.startswith('Relocation section'): part = l.split("'")[1]
    if part == '.rela.all' and 'R_RISCV_32 ' in l: at.append(int(l.split()[0], 16))
    assert not (part == '.rela.all' and ('R_RISCV_HI20' in l or 'R_RISCV_LO12' in l)), l
code = bytearray(code)
for o in at: v, = struct.unpack_from('<I', code, o - 0x40); struct.pack_into('>I', code, o - 0x40, v - 0x40)
flat = b'bFLT' + struct.pack('>IIIIIIIIIII', 4, 0x40, n, n, n, 8192, n, len(at), 1, 0, 0).ljust(60, b'\0') + bytes(code) + b''.join(struct.pack('>I', o - 0x40) for o in at)
print('rice program:', len(flat), 'bytes')
img = bytearray(open(here + '/../linux/Image', 'rb').read()); a = img.find(b'070701'); files, e = cpio.read(img, a)
drop = {'root/room', 'root/coremark', 'root/hello_linux', 'root/pi', 'etc/protocols', 'etc/services', 'etc/inittab', 'etc/issue', 'etc/init.d/rcK', 'etc/init.d/rcS', 'etc/init.d', 'init', 'etc/fstab', 'etc/os-release', 'usr/lib/os-release'}
files = [f for f in files if f['name'] not in drop and not f['name'].startswith('etc/network')]
def add(name, data, mode=0o100644):
    files[:] = [f for f in files if f['name'] != name]
    files.append(dict(name=name, mode=mode, uid=0, gid=0, rmajor=0, rminor=0, data=data if isinstance(data, bytes) else data.encode()))
add('bin/rice', flat, 0o100755); add('init', b'bin/rice', 0o120777)
for n_ in 'fetch donut blood rain life clock menu'.split(): add('bin/' + n_, b'rice', 0o120777)
for n_ in 'reboot poweroff'.split(): add('sbin/' + n_, b'../bin/rice', 0o120777)
add('etc/hostname', 'grain\n')
add('etc/profile', "export PS1='\\[\\e[1;35m\\]grain\\[\\e[0m\\] \\[\\e[1;34m\\]\\w\\[\\e[0m\\] \\[\\e[1;32m\\]>\\[\\e[0m\\] '\n")
new = cpio.write(cpio.arrange(files, a)); assert len(new) <= e - a, (len(new), e - a)
print('first disk:', len(new), 'of', e - a, 'bytes'); img[a:e] = new.ljust(e - a, b'\0'); open(here + '/../linux/Image.grain', 'wb').write(img)
