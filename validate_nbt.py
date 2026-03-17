import gzip
import struct
import sys

path = r"c:\Users\mason\Desktop\MultiMC\instances\Practice Maps\.minecraft\saves\Cow Killing Practice\level.dat"
if len(sys.argv) > 1:
    path = sys.argv[1]

with gzip.open(path, "rb") as f:
    data = f.read()

print(f"Total uncompressed bytes: {len(data)}")
print(f"First byte (tag type): {data[0]}")

tag_type = data[0]
name_len = struct.unpack(">H", data[1:3])[0]
name = data[3 : 3 + name_len].decode("utf-8")
print(f'Root: type={tag_type}, name="{name}"')

pos = 3 + name_len

def read_tag(data, pos, depth=0):
    if pos >= len(data):
        return pos
    tag_type = data[pos]
    pos += 1
    if tag_type == 0:
        print("  " * depth + "TAG_End")
        return pos
    name_len = struct.unpack(">H", data[pos : pos + 2])[0]
    pos += 2
    name = data[pos : pos + name_len].decode("utf-8")
    pos += name_len
    print("  " * depth + f"type={tag_type} name={name}")
    pos = skip_payload(data, pos, tag_type, depth)
    return pos

def skip_payload(data, pos, tag_type, depth=0):
    if tag_type == 1:
        return pos + 1
    elif tag_type == 2:
        return pos + 2
    elif tag_type == 3:
        return pos + 4
    elif tag_type == 4:
        return pos + 8
    elif tag_type == 5:
        return pos + 4
    elif tag_type == 6:
        return pos + 8
    elif tag_type == 8:
        slen = struct.unpack(">H", data[pos : pos + 2])[0]
        val = data[pos + 2 : pos + 2 + slen].decode("utf-8")
        if depth < 3:
            print("  " * (depth + 1) + f'= "{val}"')
        return pos + 2 + slen
    elif tag_type == 9:
        elem_type = data[pos]
        pos += 1
        count = struct.unpack(">i", data[pos : pos + 4])[0]
        pos += 4
        for _ in range(count):
            pos = skip_payload(data, pos, elem_type, depth + 1)
        return pos
    elif tag_type == 10:
        while True:
            child_type = data[pos]
            pos += 1
            if child_type == 0:
                break
            child_name_len = struct.unpack(">H", data[pos : pos + 2])[0]
            pos += 2
            child_name = data[pos : pos + child_name_len].decode("utf-8")
            pos += child_name_len
            if depth < 2:
                print("  " * (depth + 1) + f"type={child_type} name={child_name}")
            pos = skip_payload(data, pos, child_type, depth + 1)
        return pos
    elif tag_type == 11:
        count = struct.unpack(">i", data[pos : pos + 4])[0]
        return pos + 4 + count * 4
    elif tag_type == 12:
        count = struct.unpack(">i", data[pos : pos + 4])[0]
        return pos + 4 + count * 8
    else:
        print(f"UNKNOWN tag type {tag_type} at pos {pos}")
        return len(data)

while pos < len(data):
    pos = read_tag(data, pos, 1)
    if pos >= len(data):
        break
    if data[pos - 1] == 0 or pos >= len(data):
        break

# Also compare with a known good level.dat
import os
ref_path = r"c:\Users\mason\Desktop\MultiMC\instances\Practice Maps\.minecraft\saves\Blaze Practice\level.dat"
if os.path.exists(ref_path):
    print("\n--- Reference (Blaze Practice) ---")
    try:
        with gzip.open(ref_path, "rb") as f:
            ref = f.read()
        print(f"Ref size: {len(ref)} bytes")
        print(f"First byte: {ref[0]}")
        rt = ref[0]
        rnl = struct.unpack(">H", ref[1:3])[0]
        rn = ref[3 : 3 + rnl].decode("utf-8")
        print(f'Ref root: type={rt}, name="{rn}"')
    except Exception as e:
        print(f"Could not read ref: {e}")
