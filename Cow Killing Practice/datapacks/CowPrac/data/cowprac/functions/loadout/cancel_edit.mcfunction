# Cancel edit mode - discard changes, give saved loadout, switch to survival
scoreboard players set #editing cp.editing 0

# Change sign back to [Edit]
execute in minecraft:overworld positioned 3 67 -2 run data merge block ~ ~ ~ {Text3:'{"text":"[Edit]","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:loadout/edit_loadout"}}'}

# Reload chest from storage and give loadout to player
function cowprac:loadout/load_to_chest
function cowprac:loadout/enter_lobby
tag @a add cowprac_want_survival
function cowprac:loadout/select_loadout
