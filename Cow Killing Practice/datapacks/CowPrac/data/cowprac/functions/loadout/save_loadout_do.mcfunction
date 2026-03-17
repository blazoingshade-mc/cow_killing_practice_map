# Actual save logic - called by save_loadout only when cooldown has passed
execute if score #loadout cp.loadout matches 1 run function cowprac:loadout/save_1_to_storage
execute if score #loadout cp.loadout matches 2 run function cowprac:loadout/save_2_to_storage
execute if score #loadout cp.loadout matches 3 run function cowprac:loadout/save_3_to_storage

# Change sign back to [Edit]
execute in minecraft:overworld positioned 3 67 -2 run data merge block ~ ~ ~ {Text3:'{"text":"[Edit]","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/edit_loadout"}}'}

# Same as entering lobby - gives loadout at player's position
function cowprac:loadout/enter_lobby
tag @p add cowprac_want_survival
playsound minecraft:ui.button.click master @a ~ ~ ~ 1 1
scoreboard players set #editing cp.editing 0
function cowprac:loadout/select_loadout
