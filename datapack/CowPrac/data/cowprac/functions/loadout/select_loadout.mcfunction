# Update loadout sign with current selection (from Zero Practice)
# Sign at 3 67 -2 - Text2 shows loadout number
execute in minecraft:overworld positioned 3 67 -2 if score #loadout cp.loadout matches 1 run data modify block ~ ~ ~ Text2 set value '{"text":"1","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/edit_loadout"}}'
execute in minecraft:overworld positioned 3 67 -2 if score #loadout cp.loadout matches 2 run data modify block ~ ~ ~ Text2 set value '{"text":"2","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/edit_loadout"}}'
execute in minecraft:overworld positioned 3 67 -2 if score #loadout cp.loadout matches 3 run data modify block ~ ~ ~ Text2 set value '{"text":"3","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/edit_loadout"}}'
