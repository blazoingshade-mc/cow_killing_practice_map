# Cycle to previous loadout (from Zero Practice)
# When editing: cancel (discard changes). Otherwise: change loadout, update chest and inventory
execute unless score #editing cp.editing matches 1 run scoreboard players remove #loadout cp.loadout 1
execute if score #loadout cp.loadout matches 0 run scoreboard players set #loadout cp.loadout 3
function cowprac:loadout/select_loadout
execute unless score #editing cp.editing matches 1 run function cowprac:loadout/load_to_chest
execute unless score #editing cp.editing matches 1 run function cowprac:loadout/enter_lobby
execute if score #editing cp.editing matches 1 run function cowprac:loadout/cancel_edit
playsound minecraft:ui.button.click master @a ~ ~ ~ 1 1
