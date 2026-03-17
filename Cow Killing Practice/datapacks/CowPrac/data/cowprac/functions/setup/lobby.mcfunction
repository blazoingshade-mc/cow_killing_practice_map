# Build lobby in air at Y=64-67, spawn at 0 65 0 facing north
scoreboard players set #cowcount cp.cowcount 4
fill -5 64 -5 5 64 5 stone_bricks
fill -5 65 -5 5 68 5 air
# Wall behind chests (signs attach to blocks)
setblock -1 66 -3 stone_bricks
setblock -1 67 -3 stone_bricks
# Main chest (settings GUI) at -1 66 -2, facing south toward player
setblock -1 66 -2 chest[facing=south]
setblock -1 67 -2 oak_wall_sign[facing=south]{Text1:'{"text":"Cow Practice","color":"gold"}',Text2:'{"text":"Open chest","color":"gray"}',Text3:'{"text":"[Mob]","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:gui/cycle_mob_from_sign"}}'}

# Loadout chest at 3 66 -2, walls at 2 and 4 for side signs - all on same plane z=-2
setblock 2 66 -2 stone_bricks
setblock 3 66 -2 chest[facing=south]
setblock 4 66 -2 stone_bricks
# Signs in a row: left (prev), center (loadout + Edit/Save), right (next) - all facing south
setblock 2 67 -2 oak_wall_sign[facing=south]{Text2:'{"text":"<","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/prev_loadout"}}'}
setblock 3 67 -2 oak_wall_sign[facing=south]{Text1:'{"text":"Loadout","color":"gray","clickEvent":{"action":"run_command","value":"function cowprac:loadout/edit_loadout"}}',Text2:'{"text":"1","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/edit_loadout"}}',Text3:'{"text":"[Edit]","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/edit_loadout"}}'}
setblock 4 67 -2 oak_wall_sign[facing=south]{Text2:'{"text":">","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/next_loadout"}}'}
