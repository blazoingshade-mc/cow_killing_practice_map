"""
Generates a Minecraft 1.16.1 world save for Cow Killing Practice.
Creates level.dat with superflat void preset + correct gamerules,
and the directory structure needed for the world save.
"""

import gzip
import struct
import os
import shutil

WORLD_DIR = os.path.join(os.path.dirname(__file__), "Cow Killing Practice")
DATAPACK_SRC = os.path.join(os.path.dirname(__file__), "datapack", "CowPrac")
DATAPACK_DST = os.path.join(WORLD_DIR, "datapacks", "CowPrac")


def write_nbt_tag(buf, tag_type, name, value):
    """Write a named NBT tag to buffer."""
    buf.extend(struct.pack(">b", tag_type))
    name_bytes = name.encode("utf-8")
    buf.extend(struct.pack(">H", len(name_bytes)))
    buf.extend(name_bytes)
    write_nbt_payload(buf, tag_type, value)


def write_nbt_payload(buf, tag_type, value):
    """Write the payload portion of an NBT tag."""
    if tag_type == 1:  # Byte
        buf.extend(struct.pack(">b", value))
    elif tag_type == 2:  # Short
        buf.extend(struct.pack(">h", value))
    elif tag_type == 3:  # Int
        buf.extend(struct.pack(">i", value))
    elif tag_type == 4:  # Long
        buf.extend(struct.pack(">q", value))
    elif tag_type == 5:  # Float
        buf.extend(struct.pack(">f", value))
    elif tag_type == 6:  # Double
        buf.extend(struct.pack(">d", value))
    elif tag_type == 8:  # String
        s = value.encode("utf-8")
        buf.extend(struct.pack(">H", len(s)))
        buf.extend(s)
    elif tag_type == 9:  # List
        elem_type, elements = value
        buf.extend(struct.pack(">b", elem_type))
        buf.extend(struct.pack(">i", len(elements)))
        for elem in elements:
            write_nbt_payload(buf, elem_type, elem)
    elif tag_type == 10:  # Compound
        for child in value:
            write_nbt_tag(buf, *child)
        buf.extend(struct.pack(">b", 0))  # TAG_End
    elif tag_type == 11:  # Int Array
        buf.extend(struct.pack(">i", len(value)))
        for v in value:
            buf.extend(struct.pack(">i", v))
    elif tag_type == 12:  # Long Array
        buf.extend(struct.pack(">i", len(value)))
        for v in value:
            buf.extend(struct.pack(">q", v))


TAG_BYTE = 1
TAG_SHORT = 2
TAG_INT = 3
TAG_LONG = 4
TAG_FLOAT = 5
TAG_DOUBLE = 6
TAG_STRING = 8
TAG_LIST = 9
TAG_COMPOUND = 10
TAG_INT_ARRAY = 11
TAG_LONG_ARRAY = 12


def make_gamerules():
    """Gamerules compound entries (all stored as TAG_String in MC)."""
    rules = {
        "announceAdvancements": "false",
        "commandBlockOutput": "false",
        "doDaylightCycle": "false",
        "doEntityDrops": "true",
        "doFireTick": "false",
        "doInsomnia": "false",
        "doImmediateRespawn": "true",
        "doMobLoot": "true",
        "doMobSpawning": "false",
        "doPatrolSpawning": "false",
        "doTileDrops": "true",
        "doTraderSpawning": "false",
        "doWeatherCycle": "false",
        "drowningDamage": "true",
        "fallDamage": "true",
        "fireDamage": "true",
        "forgiveDeadPlayers": "true",
        "keepInventory": "true",
        "logAdminCommands": "true",
        "maxCommandChainLength": "65536",
        "maxEntityCramming": "24",
        "mobGriefing": "false",
        "naturalRegeneration": "true",
        "randomTickSpeed": "3",
        "reducedDebugInfo": "false",
        "sendCommandFeedback": "true",
        "showDeathMessages": "true",
        "spawnRadius": "0",
        "spectatorsGenerateChunks": "true",
        "universalAnger": "false",
        "disableElytraMovementCheck": "false",
        "disableRaids": "false",
        "doLimitedCrafting": "false",
    }
    return [(TAG_STRING, k, v) for k, v in rules.items()]


def make_flat_generator_settings():
    """Superflat: ground at Y=64 so spawn at Y=65 works (bedrock + 61 stone + 2 dirt + 1 grass = 65 layers, Y0-Y64)."""
    layers = [
        [(TAG_STRING, "block", "minecraft:bedrock"), (TAG_INT, "height", 1)],
        [(TAG_STRING, "block", "minecraft:stone"), (TAG_INT, "height", 61)],
        [(TAG_STRING, "block", "minecraft:dirt"), (TAG_INT, "height", 2)],
        [(TAG_STRING, "block", "minecraft:grass_block"), (TAG_INT, "height", 1)],
    ]
    structures_compound = [
        (TAG_COMPOUND, "structures", [])
    ]
    return [
        (TAG_LIST, "layers", (TAG_COMPOUND, layers)),
        (TAG_STRING, "biome", "minecraft:plains"),
        (TAG_BYTE, "features", 0),
        (TAG_BYTE, "lakes", 0),
        (TAG_COMPOUND, "structures", structures_compound),
    ]


def make_dimension(dim_type, generator):
    """Create a dimension entry."""
    return [
        (TAG_STRING, "type", dim_type),
        (TAG_COMPOUND, "generator", generator),
    ]


def make_overworld_generator():
    return [
        (TAG_STRING, "type", "minecraft:flat"),
        (TAG_COMPOUND, "settings", make_flat_generator_settings()),
    ]


def make_noise_generator(seed, settings, dim_type):
    biome_source_type = "minecraft:multi_noise" if "nether" in dim_type else "minecraft:the_end"
    biome_source = [
        (TAG_STRING, "type", biome_source_type),
        (TAG_LONG, "seed", seed),
    ]
    if "nether" in dim_type:
        biome_source.append((TAG_STRING, "preset", "minecraft:nether"))
    return [
        (TAG_STRING, "type", "minecraft:noise"),
        (TAG_LONG, "seed", seed),
        (TAG_STRING, "settings", settings),
        (TAG_COMPOUND, "biome_source", biome_source),
    ]


def make_world_gen_settings(seed=0):
    return [
        (TAG_LONG, "seed", seed),
        (TAG_BYTE, "generate_features", 0),
        (TAG_COMPOUND, "dimensions", [
            (TAG_COMPOUND, "minecraft:overworld", make_dimension(
                "minecraft:overworld", make_overworld_generator()
            )),
            (TAG_COMPOUND, "minecraft:the_nether", make_dimension(
                "minecraft:the_nether",
                make_noise_generator(seed, "minecraft:nether", "minecraft:the_nether")
            )),
            (TAG_COMPOUND, "minecraft:the_end", make_dimension(
                "minecraft:the_end",
                make_noise_generator(seed, "minecraft:end", "minecraft:the_end")
            )),
        ]),
    ]


def make_data_packs():
    return [
        (TAG_LIST, "Enabled", (TAG_STRING, ["vanilla", "file/CowPrac"])),
        (TAG_LIST, "Disabled", (TAG_STRING, [])),
    ]


def make_version():
    return [
        (TAG_BYTE, "Snapshot", 0),
        (TAG_INT, "Id", 2567),
        (TAG_STRING, "Name", "1.16.1"),
    ]


def make_level_dat():
    """Build the full level.dat NBT structure for 1.16.1."""
    import time
    data_compound = [
        (TAG_INT, "version", 19133),
        (TAG_INT, "DataVersion", 2567),
        (TAG_COMPOUND, "Version", make_version()),
        (TAG_STRING, "LevelName", "Cow Killing Practice"),
        (TAG_INT, "GameType", 0),
        (TAG_BYTE, "hardcore", 0),
        (TAG_BYTE, "Difficulty", 2),  # Normal
        (TAG_BYTE, "DifficultyLocked", 0),
        (TAG_BYTE, "allowCommands", 1),
        (TAG_INT, "SpawnX", 0),
        (TAG_INT, "SpawnY", 65),
        (TAG_INT, "SpawnZ", 0),
        (TAG_LONG, "Time", 6000),
        (TAG_LONG, "DayTime", 6000),
        (TAG_LONG, "LastPlayed", int(time.time() * 1000)),
        (TAG_BYTE, "initialized", 1),
        (TAG_BYTE, "WasModded", 0),
        (TAG_BYTE, "raining", 0),
        (TAG_INT, "rainTime", 0),
        (TAG_BYTE, "thundering", 0),
        (TAG_INT, "thunderTime", 0),
        (TAG_INT, "clearWeatherTime", 999999999),
        (TAG_DOUBLE, "BorderCenterX", 0.0),
        (TAG_DOUBLE, "BorderCenterZ", 0.0),
        (TAG_DOUBLE, "BorderSize", 60000000.0),
        (TAG_DOUBLE, "BorderSizeLerpTarget", 60000000.0),
        (TAG_LONG, "BorderSizeLerpTime", 0),
        (TAG_DOUBLE, "BorderSafeZone", 5.0),
        (TAG_DOUBLE, "BorderDamagePerBlock", 0.2),
        (TAG_DOUBLE, "BorderWarningBlocks", 5.0),
        (TAG_DOUBLE, "BorderWarningTime", 15.0),
        (TAG_INT, "WanderingTraderSpawnChance", 0),
        (TAG_INT, "WanderingTraderSpawnDelay", 0),
        (TAG_LIST, "ServerBrands", (TAG_STRING, ["vanilla"])),
        (TAG_COMPOUND, "CustomBossEvents", []),
        (TAG_LIST, "ScheduledEvents", (TAG_COMPOUND, [])),
        (TAG_COMPOUND, "GameRules", make_gamerules()),
        (TAG_COMPOUND, "DataPacks", make_data_packs()),
        (TAG_COMPOUND, "WorldGenSettings", make_world_gen_settings(seed=42)),
    ]

    buf = bytearray()
    write_nbt_tag(buf, TAG_COMPOUND, "", [(TAG_COMPOUND, "Data", data_compound)])
    return bytes(buf)


def generate():
    if os.path.exists(WORLD_DIR):
        shutil.rmtree(WORLD_DIR)

    os.makedirs(WORLD_DIR, exist_ok=True)
    os.makedirs(os.path.join(WORLD_DIR, "datapacks"), exist_ok=True)
    os.makedirs(os.path.join(WORLD_DIR, "data"), exist_ok=True)

    nbt_data = make_level_dat()
    level_dat_path = os.path.join(WORLD_DIR, "level.dat")
    with gzip.open(level_dat_path, "wb") as f:
        f.write(nbt_data)

    session_lock_path = os.path.join(WORLD_DIR, "session.lock")
    with open(session_lock_path, "wb") as f:
        f.write(struct.pack(">q", 0))

    if os.path.exists(DATAPACK_SRC):
        if os.path.exists(DATAPACK_DST):
            shutil.rmtree(DATAPACK_DST)
        shutil.copytree(DATAPACK_SRC, DATAPACK_DST)
        print(f"Copied datapack from {DATAPACK_SRC} -> {DATAPACK_DST}")
    else:
        print(f"WARNING: Datapack source not found at {DATAPACK_SRC}")

    # World icon - must be 64x64 PNG for Minecraft world selection
    icon_src = os.path.join(os.path.dirname(__file__), "icon.png")
    icon_dst = os.path.join(WORLD_DIR, "icon.png")
    if os.path.exists(icon_src):
        try:
            from PIL import Image
            img = Image.open(icon_src)
            if img.size != (64, 64):
                img = img.resize((64, 64), Image.LANCZOS)
            img.save(icon_dst, "PNG")
            print(f"  icon.png: {icon_dst} (64x64)")
        except ImportError:
            shutil.copy2(icon_src, icon_dst)
            print(f"  icon.png: {icon_dst} (install Pillow for 64x64 resize)")
        except Exception as e:
            shutil.copy2(icon_src, icon_dst)
            print(f"  icon.png: {icon_dst} (resize failed: {e})")

    print(f"World generated at: {WORLD_DIR}")
    print(f"  level.dat: {level_dat_path}")
    print(f"  session.lock: {session_lock_path}")
    print()
    print("To use: copy the 'Cow Killing Practice' folder into your")
    print("  Practice Maps\\.minecraft\\saves\\ directory.")


if __name__ == "__main__":
    generate()
