# Internal: load loadout 1 (no tellraw - for start_run)
# Workaround for MC-138299: loot give mine ignores chest contents in 1.16
# Spawn item entities and copy from storage - player picks them up
clear @s
execute as @s at @s run function cowprac:loadout/spawn_items_from_storage_1
