import struct, os
d = os.path.expanduser('./.icons/blank/cursors')
os.makedirs(d, exist_ok=True)
chunk = struct.pack('<9I', 36, 0xfffd0002, 1, 1, 1, 1, 0, 0, 0) + b'\0\0\0\0'
data = struct.pack('<4sIII', b'Xcur', 16, 0x10000, 1) + struct.pack('<3I', 0xfffd0002, 1, 28) + chunk
names = "left_ptr default arrow top_left_arrow pointer hand1 hand2 text xterm watch wait left_ptr_watch crosshair fleur grab grabbing".split()
for n in names:
    open(os.path.join(d, n), 'wb').write(data)
open(os.path.expanduser('./.icons/blank/index.theme'), 'w').write("[Icon Theme]\nName=blank\n")
