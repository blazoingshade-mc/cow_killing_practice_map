# Internal: load loadout 2 (no tellraw)
# Workaround for MC-138299: loot give mine ignores chest contents in 1.16
# Spawn item entities and copy from storage - player picks them up
clear @s
execute as @s at @s run function cowprac:loadout/spawn_items_from_storage_2
