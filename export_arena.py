"""
Export a Minecraft structure block .nbt file to mcfunction commands.
Use this to bake your in-game arena builds into the datapack (persists across world generations).

Workflow:
1. Build arena in template area (see ARENA_BUILDING.md for coords)
2. Save with structure block: /give @s structure_block, set to SAVE, name "cowprac:plains" (or forest/acacia)
3. Copy .nbt to arenas/ folder (e.g. arenas/plains.nbt)
4. Run: python export_arena.py arenas/plains.nbt plains
5. Paste output into datapack/CowPrac/data/cowprac/functions/arena/build_templates.mcfunction

Usage:
  python export_arena.py <structure.nbt> <arena_name> [-o output.mcfunction]
  python export_arena.py <structure.nbt> <arena_name> --inspect   # debug: show palette & block stats
  python export_arena.py <structure.nbt> <arena_name> --dump-nbt # dump full NBT structure (find palette)

  If -o is omitted, writes to datapack/.../arena/<arena_name>_template.mcfunction

Examples:
  python export_arena.py arenas/plains_arena.nbt plains
  python export_arena.py arenas/forest_arena.nbt forest -o output.mcfunction
"""

import sys
import os
import gzip
import struct

# Resolve paths relative to script location (works regardless of cwd)
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))

# Try nbtlib first (cleaner), fall back to manual parse
try:
    from nbtlib.contrib.minecraft import StructureFile
    HAS_NBTLIB = True
except ImportError:
    HAS_NBTLIB = False


def parse_nbt_structure(path, return_palette=False, debug_root=None):
    """Read structure file, return (size, blocks) or (size, blocks, palette_strs) if return_palette.
    If debug_root is a dict, it will be filled with the parsed root for inspection."""
    with open(path, "rb") as f:
        data = f.read()
    if data[:2] == b"\x1f\x8b":
        data = gzip.decompress(data)

    def read_tag(data, pos):
        tag_type = data[pos]
        pos += 1
        if tag_type == 0:
            return None, pos
        name_len = struct.unpack(">H", data[pos:pos+2])[0]
        pos += 2
        name = data[pos:pos+name_len].decode("utf-8")
        pos += name_len
        if tag_type == 8:  # String
            slen = struct.unpack(">H", data[pos:pos+2])[0]
            val = data[pos+2:pos+2+slen].decode("utf-8")
            return val, pos + 2 + slen
        elif tag_type == 3:  # Int
            return struct.unpack(">i", data[pos:pos+4])[0], pos + 4
        elif tag_type == 11:  # Int array
            count = struct.unpack(">i", data[pos:pos+4])[0]
            arr = list(struct.unpack(">%di" % count, data[pos+4:pos+4+count*4]))
            return arr, pos + 4 + count * 4
        elif tag_type == 9:  # List
            elem_type = data[pos]
            pos += 1
            count = struct.unpack(">i", data[pos:pos+4])[0]
            pos += 4
            items = []
            for _ in range(count):
                if elem_type == 10:  # Compound
                    item, pos = read_compound(data, pos)
                    items.append(item)
                elif elem_type == 3:
                    v, pos = struct.unpack(">i", data[pos:pos+4])[0], pos + 4
                    items.append(v)
                elif elem_type == 8:
                    slen = struct.unpack(">H", data[pos:pos+2])[0]
                    v = data[pos+2:pos+2+slen].decode("utf-8")
                    items.append(v)
                    pos += 2 + slen
                else:
                    pos += 1  # Skip for simplicity
            return items, pos
        elif tag_type == 10:
            return read_compound(data, pos)
        return None, pos + 1

    def read_compound(data, pos):
        result = {}
        while pos < len(data):
            tag_type = data[pos]
            pos += 1
            if tag_type == 0:
                break
            name_len = struct.unpack(">H", data[pos:pos+2])[0]
            pos += 2
            name = data[pos:pos+name_len].decode("utf-8")
            pos += name_len
            if tag_type == 8:
                slen = struct.unpack(">H", data[pos:pos+2])[0]
                result[name] = data[pos+2:pos+2+slen].decode("utf-8")
                pos += 2 + slen
            elif tag_type == 3:
                result[name] = struct.unpack(">i", data[pos:pos+4])[0]
                pos += 4
            elif tag_type == 9:
                elem_type = data[pos]
                pos += 1
                count = struct.unpack(">i", data[pos:pos+4])[0]
                pos += 4
                items = []
                for _ in range(count):
                    if elem_type == 10:
                        item, pos = read_compound(data, pos)
                        items.append(item)
                    elif elem_type == 3:
                        v = struct.unpack(">i", data[pos:pos+4])[0]
                        items.append(v)
                        pos += 4
                    else:
                        pos += 1
                result[name] = items
            elif tag_type == 11:
                count = struct.unpack(">i", data[pos:pos+4])[0]
                result[name] = list(struct.unpack(">%di" % count, data[pos+4:pos+4+count*4]))
                pos += 4 + count * 4
            elif tag_type == 10:
                item, pos = read_compound(data, pos)
                result[name] = item
            else:
                pos += 1
        return result, pos

    # Parse root
    pos = 0
    if data[pos] == 10:
        pos += 1
        name_len = struct.unpack(">H", data[pos:pos+2])[0]
        pos += 2 + name_len
    root, _ = read_compound(data, pos)

    # Debug: dump full structure before unwrapping (to find where palette lives)
    if debug_root is not None and debug_root.get("_dump_nbt"):
        def _dump(d, prefix=""):
            if not isinstance(d, dict):
                return
            for k, v in d.items():
                if isinstance(v, dict):
                    print(f"{prefix}{k}: dict keys={list(v.keys())[:15]}")
                    _dump(v, prefix + "  ")
                elif isinstance(v, list):
                    print(f"{prefix}{k}: list len={len(v)}" + (f" elem0={v[0]}" if v and not isinstance(v[0], (dict, list)) else ""))
                    if v and isinstance(v[0], dict) and len(v[0]) < 10:
                        print(f"{prefix}  first elem keys: {list(v[0].keys())}")
                else:
                    print(f"{prefix}{k}: {str(v)[:50]}")
        print("=== Full NBT structure (before unwrap) ===")
        _dump(root)
        debug_root.pop("_dump_nbt", None)

    # Handle nested structure (Data wrapper, empty-name root, etc.)
    while True:
        if "Data" in root:
            root = root["Data"]
        elif "" in root and isinstance(root.get(""), dict):
            root = root[""]
        else:
            break

    if debug_root is not None:
        debug_root.clear()
        debug_root["keys"] = list(root.keys()) if isinstance(root, dict) else []
        debug_root["palette_len"] = len(root.get("palette", []))
        debug_root["palettes_len"] = len(root.get("palettes", [])) if "palettes" in root else 0
        debug_root["blocks_len"] = len(root.get("blocks", []))
        if root.get("palette"):
            p0 = root["palette"][0]
            debug_root["palette0"] = p0 if isinstance(p0, str) else (p0.get("Name", "?") if isinstance(p0, dict) else str(p0))
        # Dump first block structure when no palette (diagnose alternate format)
        blks = root.get("blocks", [])
        if blks and not root.get("palette") and "palettes" not in root:
            b0 = blks[0] if isinstance(blks[0], dict) else {}
            debug_root["block0_keys"] = list(b0.keys()) if isinstance(b0, dict) else []
            sample = {}
            for k, v in (b0.items() if isinstance(b0, dict) else []):
                if isinstance(v, dict):
                    sample[k] = "dict:" + str(list(v.keys())[:5])
                elif isinstance(v, list):
                    sample[k] = f"list[{len(v)}]" + (str(v[:3]) if v and not isinstance(v[0], (dict, list)) else "")
                else:
                    sample[k] = str(v)[:60]
            debug_root["block0_sample"] = sample

    size = root.get("size", [0, 0, 0])
    if isinstance(size, list) and len(size) >= 3:
        pass
    else:
        size = [0, 0, 0]

    # Some structures (e.g. shipwrecks) use "palettes" (plural); use first palette
    palette = root.get("palette", [])
    if not palette and "palettes" in root:
        palettes = root["palettes"]
        palette = palettes[0] if palettes else []
    blocks = root.get("blocks", [])

    # Normalize palette to block state strings
    palette_strs = []
    for p in palette:
        if isinstance(p, dict):
            name = p.get("Name", "minecraft:air")
            props = p.get("Properties", {})
            if props:
                parts = [f"{k}={v}" for k, v in sorted(props.items())]
                palette_strs.append(f"{name}[{','.join(parts)}]")
            else:
                palette_strs.append(name)
        elif isinstance(p, str):
            palette_strs.append(p)
        else:
            palette_strs.append("minecraft:air")

    # Normalize blocks to (x,y,z, state_str)
    block_list = []
    for b in blocks:
        if isinstance(b, dict):
            pos_list = b.get("pos", [0, 0, 0])
            x, y, z = pos_list[0], pos_list[1], pos_list[2]
            state_val = b.get("state")
            # Format 1: state is int (palette index)
            if isinstance(state_val, int):
                state_str = palette_strs[state_val] if state_val < len(palette_strs) else "minecraft:air"
            # Format 2: state is compound with Name/Properties (inline block state, no palette)
            elif isinstance(state_val, dict):
                name = state_val.get("Name", "minecraft:air")
                props = state_val.get("Properties", {})
                if props and isinstance(props, dict):
                    parts = [f"{k}={v}" for k, v in sorted(props.items())]
                    state_str = f"{name}[{','.join(parts)}]"
                else:
                    state_str = name
            else:
                state_str = "minecraft:air"
            block_list.append((x, y, z, state_str))

    return size, block_list


def blocks_to_commands(blocks, base_x, base_y, base_z):
    """Convert block list to setblock commands."""
    commands = []
    for x, y, z, state in blocks:
        commands.append(f"setblock {x + base_x} {y + base_y} {z + base_z} {state}")
    return commands


# Template base positions (where each arena is built in the world)
# Y=62 so structures sit on ground (lowered by 2 from original 64)
TEMPLATE_BASES = {
    "plains": (100, 62, 90),
    "forest": (130, 62, 90),
    "acacia": (160, 62, 90),
}


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        print("\nUsage: python export_arena.py <structure.nbt> <arena_name> [-o output.mcfunction]")
        sys.exit(1)

    path = sys.argv[1]
    output_path = None
    do_inspect = "--inspect" in sys.argv
    do_dump_nbt = "--dump-nbt" in sys.argv
    args = [a for a in sys.argv[3:] if a not in ("--inspect", "--dump-nbt")]
    if "-o" in args:
        idx = args.index("-o")
        if idx + 1 < len(args):
            output_path = args[idx + 1]
            args = args[:idx] + args[idx + 2:]
    # Resolve relative to project root (script dir)
    if not os.path.isabs(path):
        path = os.path.join(SCRIPT_DIR, path)
    if not os.path.exists(path):
        print(f"File not found: {path}")
        print(f"  (resolved from: {sys.argv[1]})")
        print("  Put your .nbt files in the arenas/ folder and try again.")
        sys.exit(1)

    arena_name = sys.argv[2].lower()

    if len(args) >= 3:
        base_x, base_y, base_z = int(args[0]), int(args[1]), int(args[2])
    elif arena_name in TEMPLATE_BASES:
        base_x, base_y, base_z = TEMPLATE_BASES[arena_name]
    else:
        print(f"Unknown arena '{arena_name}'. Use plains, forest, or acacia, or provide base_x base_y base_z.")
        sys.exit(1)

    debug_info = {"_dump_nbt": do_dump_nbt} if (do_inspect or do_dump_nbt) else None
    try:
        size, blocks = parse_nbt_structure(path, debug_root=debug_info if (do_inspect or do_dump_nbt) else None)
    except Exception as e:
        print(f"Error reading structure: {e}")
        sys.exit(1)

    if not blocks:
        print("No blocks found in structure.")
        sys.exit(1)

    if do_inspect or do_dump_nbt:
        if do_dump_nbt:
            sys.exit(0)  # dump already printed during parse
        from collections import Counter
        print(f"Structure size: {size[0]} x {size[1]} x {size[2]}")
        print(f"Total blocks: {len(blocks)}")
        block_counts = Counter(b[3] for b in blocks)
        print("\nBlock types (top 20):")
        for block, count in block_counts.most_common(20):
            pct = 100 * count / len(blocks)
            print(f"  {count:6} ({pct:5.1f}%)  {block}")
        if block_counts.get("minecraft:air", 0) == len(blocks):
            print("\n*** WARNING: All blocks are air! ***")
            print("  Raw structure info:", debug_info)
            print("  Possible causes:")
            print("  1. Use cowprac:forest (NOT minecraft:forest) - see ARENA_BUILDING.md")
            print("  2. Structure block corners wrong - DETECT must show your build in the outline")
            print("  3. Ruined portal: try saving forest WITHOUT it first to isolate")
            print("  4. Chunks not loaded: stand in the arena, wait, then save")
        sys.exit(0)

    commands = blocks_to_commands(blocks, base_x, base_y, base_z)

    lines = [f"# {arena_name} template - exported from structure, base {base_x} {base_y} {base_z}"]
    for cmd in commands:
        lines.append(cmd)

    if output_path is None and arena_name in TEMPLATE_BASES:
        output_path = os.path.join(SCRIPT_DIR, "datapack", "CowPrac", "data", "cowprac", "functions", "arena", f"{arena_name}_template.mcfunction")
    if output_path and not os.path.isabs(output_path):
        output_path = os.path.join(SCRIPT_DIR, output_path)

    if output_path:
        with open(output_path, "w") as f:
            f.write("\n".join(lines))
        print(f"Wrote {len(commands)} commands to {output_path}")
    else:
        for line in lines:
            print(line)


if __name__ == "__main__":
    main()
