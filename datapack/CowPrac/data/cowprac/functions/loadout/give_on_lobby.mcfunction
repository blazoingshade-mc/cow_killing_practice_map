# Give loadout to player when entering lobby (run as @s)
# Clears inventory and spawns loadout items at player's feet
clear @s
execute if score #loadout cp.loadout matches 1 run function cowprac:loadout/spawn_items_from_storage_1
execute if score #loadout cp.loadout matches 2 run function cowprac:loadout/spawn_items_from_storage_2
execute if score #loadout cp.loadout matches 3 run function cowprac:loadout/spawn_items_from_storage_3
