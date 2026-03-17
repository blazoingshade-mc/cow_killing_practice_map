# Load selected loadout when starting a run (called from start_run)
# Uses #loadout cp.loadout (1, 2, or 3) - no tellraw when called from start
execute if score #loadout cp.loadout matches 1 run function cowprac:loadout/load_1_internal
execute if score #loadout cp.loadout matches 2 run function cowprac:loadout/load_2_internal
execute if score #loadout cp.loadout matches 3 run function cowprac:loadout/load_3_internal
