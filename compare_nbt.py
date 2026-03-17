import gzip
import struct

def parse_nbt(data, pos=0, depth=0, max_depth=3):
    """Parse NBT and return (pos, structure_dict)."""
    results = []
    while pos < len(data):
        tag_type = data[pos]
        pos += 1
        if tag_type == 0:
            break
        name_len = struct.unpack(">H", data[pos:pos+2])[0]
        pos += 2
        name = data[pos:pos+name_len].decode("utf-8")
        pos += name_len
        val, pos = read_payload(data, pos, tag_type, depth, max_depth)
        results.append((tag_type, name, val))
    return pos, results

def read_payload(data, pos, tag_type, depth=0, max_depth=3):
    if tag_type == 1:
        return struct.unpack(">b", data[pos:pos+1])[0], pos + 1
    elif tag_type == 2:
        return struct.unpack(">h", data[pos:pos+2])[0], pos + 2
    elif tag_type == 3:
        return struct.unpack(">i", data[pos:pos+4])[0], pos + 4
    elif tag_type == 4:
        return struct.unpack(">q", data[pos:pos+8])[0], pos + 8
    elif tag_type == 5:
        return struct.unpack(">f", data[pos:pos+4])[0], pos + 4
    elif tag_type == 6:
        return struct.unpack(">d", data[pos:pos+8])[0], pos + 8
    elif tag_type == 8:
        slen = struct.unpack(">H", data[pos:pos+2])[0]
        val = data[pos+2:pos+2+slen].decode("utf-8")
        return val, pos + 2 + slen
    elif tag_type == 9:
        elem_type = data[pos]
        pos += 1
        count = struct.unpack(">i", data[pos:pos+4])[0]
        pos += 4
        items = []
        for _ in range(count):
            val, pos = read_payload(data, pos, elem_type, depth+1, max_depth)
            items.append(val)
        return items, pos
    elif tag_type == 10:
        if depth < max_depth:
            pos, children = parse_nbt(data, pos, depth+1, max_depth)
            return children, pos
        else:
            level = 1
            while level > 0 and pos < len(data):
                t = data[pos]
                pos += 1
                if t == 0:
                    level -= 1
                    continue
                nl = struct.unpack(">H", data[pos:pos+2])[0]
                pos += 2 + nl
                if t == 10:
                    level += 1
                elif t in (1,):
                    pos += 1
                elif t in (2,):
                    pos += 2
                elif t in (3, 5):
                    pos += 4
                elif t in (4, 6):
                    pos += 8
                elif t == 8:
                    sl = struct.unpack(">H", data[pos:pos+2])[0]
                    pos += 2 + sl
                elif t == 9:
                    et = data[pos]; pos += 1
                    ec = struct.unpack(">i", data[pos:pos+4])[0]; pos += 4
                    for _ in range(ec):
                        _, pos = read_payload(data, pos, et, depth+2, 0)
                elif t == 11:
                    c = struct.unpack(">i", data[pos:pos+4])[0]
                    pos += 4 + c * 4
                elif t == 12:
                    c = struct.unpack(">i", data[pos:pos+4])[0]
                    pos += 4 + c * 8
            return "COMPOUND_SKIPPED", pos
    elif tag_type == 11:
        count = struct.unpack(">i", data[pos:pos+4])[0]
        return f"IntArray[{count}]", pos + 4 + count * 4
    elif tag_type == 12:
        count = struct.unpack(">i", data[pos:pos+4])[0]
        return f"LongArray[{count}]", pos + 4 + count * 8
    return None, pos

TAG_NAMES = {1:"Byte",2:"Short",3:"Int",4:"Long",5:"Float",6:"Double",8:"String",9:"List",10:"Compound",11:"IntArray",12:"LongArray"}

def print_tree(entries, indent=0):
    for (tt, name, val) in entries:
        tn = TAG_NAMES.get(tt, f"?{tt}")
        if isinstance(val, list) and val and isinstance(val[0], tuple):
            print(" " * indent + f"[{tn}] {name}")
            print_tree(val, indent + 2)
        elif isinstance(val, list):
            print(" " * indent + f"[{tn}] {name} = list({len(val)})")
        elif isinstance(val, str) and len(val) > 80:
            print(" " * indent + f"[{tn}] {name} = {val[:80]}...")
        else:
            print(" " * indent + f"[{tn}] {name} = {val}")

ref_path = r"c:\Users\mason\Desktop\MultiMC\instances\Practice Maps\.minecraft\saves\Blaze Practice\level.dat"
our_path = r"c:\Users\mason\Desktop\MultiMC\instances\Practice Maps\.minecraft\saves\Cow Killing Practice\level.dat"

print("=== REFERENCE (Blaze Practice) ===")
with gzip.open(ref_path, "rb") as f:
    ref_data = f.read()
# Skip root compound header
pos = 0
rt = ref_data[0]; pos = 1
rnl = struct.unpack(">H", ref_data[1:3])[0]; pos = 3 + rnl
_, ref_tree = parse_nbt(ref_data, pos, 0, 2)
print_tree(ref_tree)

print("\n=== OURS (Cow Killing Practice) ===")
with gzip.open(our_path, "rb") as f:
    our_data = f.read()
pos = 0
rt = our_data[0]; pos = 1
rnl = struct.unpack(">H", our_data[1:3])[0]; pos = 3 + rnl
_, our_tree = parse_nbt(our_data, pos, 0, 2)
print_tree(our_tree)

# Compare top-level names
ref_names = {e[1] for e in ref_tree[0][2]} if ref_tree else set()
our_names = {e[1] for e in our_tree[0][2]} if our_tree else set()
print("\n=== Fields in REF but not OURS ===")
for n in sorted(ref_names - our_names):
    print(f"  MISSING: {n}")
print("\n=== Fields in OURS but not REF ===")
for n in sorted(our_names - ref_names):
    print(f"  EXTRA: {n}")
