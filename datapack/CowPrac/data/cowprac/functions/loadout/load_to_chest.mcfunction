# Load selected loadout into the loadout chest (3 66 -2)
execute in minecraft:overworld positioned 3 66 -2 run data modify block ~ ~ ~ Items set value []
execute if score #loadout cp.loadout matches 1 run function cowprac:loadout/load_1_to_chest
execute if score #loadout cp.loadout matches 2 run function cowprac:loadout/load_2_to_chest
execute if score #loadout cp.loadout matches 3 run function cowprac:loadout/load_3_to_chest
