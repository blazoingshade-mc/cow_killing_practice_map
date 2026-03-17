# Building Custom Arenas (Hard-coded in Code)

Arena designs live in the **datapack source code** and persist across world generations. When you run `generate_world.py`, the datapack is copied into the world—so your arena code is always included.

## Where the Code Lives

- **`arena/build_templates.mcfunction`** – Calls the three template builders
- **`arena/plains_template.mcfunction`**, **`forest_template.mcfunction`**, **`acacia_template.mcfunction`** – Arena block definitions (overwritten by export script)
- **`arena/plains.mcfunction`**, **`forest.mcfunction`**, **`acacia.mcfunction`** – Clone each template to the arena when a round starts

On first world load, `build_templates` runs and builds the templates. When you start a round, the arena is cleared and cloned from the template.

## Workflow: Build In-Game → Export to Code

1. **Load the world** and go to a template area:
   - Plains: `/tp 110 65 100`
   - Forest: `/tp 140 65 100`
   - Acacia: `/tp 170 65 100`

2. **Build your arena** in creative mode (21×21 area, Y 62+).

3. **Save with structure block:**
   - `/give @s structure_block`
   - Set mode to **SAVE**
   - Set structure name: **`cowprac:plains`** (or `cowprac:forest` / `cowprac:acacia`)
   - **Important:** Use the `cowprac:` namespace. Do NOT use `minecraft:forest` etc.—that can cause all-air exports.
   - Set corner 1 and corner 2 to the bounds of your build (or use Corner mode + DETECT)
   - Click **Save**

4. **Copy the .nbt file** from:
   ```
   saves/<YourWorld>/generated/cowprac/structures/plains.nbt
   ```
   (or `forest.nbt` / `acacia.nbt`) into the `arenas/` folder.
   If you used `minecraft:forest`, the file would be in `generated/minecraft/structures/`—use `cowprac:` instead.

5. **Export to mcfunction** (writes directly to the datapack):
   ```bash
   python export_arena.py arenas/plains_arena.nbt plains
   ```
   This writes to `datapack/.../arena/plains_template.mcfunction`. Run for each arena:
   ```bash
   python export_arena.py arenas/plains_arena.nbt plains
   python export_arena.py arenas/forest_arena.nbt forest
   python export_arena.py arenas/acacia_arena.nbt acacia
   ```

6. **Regenerate the world** – Run `generate_world.py` and copy the world to your saves folder. Your arena design is now in the code and will be used every time.

## Template Regions

| Arena  | Template Base (X Y Z) | Region        |
|--------|----------------------|---------------|
| Plains | 100 62 90            | 100–120, 62–80, 90–110 |
| Forest | 130 62 90            | 130–150, 62–80, 90–110 |
| Acacia | 160 62 90            | 160–180, 62–80, 90–110 |

## Tips

- The arena is cloned to X -10 to 10, Z 90 to 110. The player spawns at 0 63 100.
- Stay within Y 64–65 for the main platform; you can go higher for trees/decorations.
- After editing `build_templates.mcfunction`, run `generate_world.py` to create a fresh world with your changes.
- The export script outputs `setblock` commands. You can manually merge adjacent same-blocks into `fill` for shorter functions.

## Troubleshooting

**Forest (or any arena) exports as all air / huge hole:**
- Run `python export_arena.py arenas/forest.nbt forest --inspect` to see block stats.
- If all blocks are air: the structure block may have captured the wrong area. Re-save with corners set correctly.
- **Ruined portals** and other generated structures can sometimes cause odd behavior. Try saving the forest *without* the ruined portal first to confirm the export works, then add it back.
