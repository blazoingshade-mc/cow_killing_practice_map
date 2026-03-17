# Loadout system from Zero Practice map (https://github.com/Mescht/Zero-Practice)
# Load loadout into chest, switch to creative - player opens chest, takes items, edits, puts back, clicks Save
scoreboard players set #editing cp.editing 1
scoreboard players set #edit_cooldown cp.edit_cooldown 40

# Clear player inventory for fresh start - they build loadout from chest
clear @a

# Load selected loadout into the loadout chest (3 66 -2)
function cowprac:loadout/load_to_chest

# Change sign to [Save] - Text1/Text2 have no click so user can open chest without re-triggering
execute in minecraft:overworld positioned 3 67 -2 run data merge block ~ ~ ~ {Text1:'{"text":"Loadout","color":"gray"}',Text3:'{"text":"[Save]","color":"green","clickEvent":{"action":"run_command","value":"function cowprac:loadout/save_loadout"}}'}
execute if score #loadout cp.loadout matches 1 run data modify block 3 67 -2 Text2 set value '{"text":"1","color":"gold"}'
execute if score #loadout cp.loadout matches 2 run data modify block 3 67 -2 Text2 set value '{"text":"2","color":"gold"}'
execute if score #loadout cp.loadout matches 3 run data modify block 3 67 -2 Text2 set value '{"text":"3","color":"gold"}'

# Tag player - tick will switch to creative (tick runs with server permissions)
tag @s add cowprac_want_creative
playsound minecraft:ui.button.click master @a ~ ~ ~ 1 1
