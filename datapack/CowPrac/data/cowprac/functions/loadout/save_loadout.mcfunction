# Cooldown prevents accidental Save when opening chest (2 sec after Edit)
execute if score #edit_cooldown cp.edit_cooldown matches 1.. run tellraw @a [{"text":"Wait 2 seconds before saving","color":"red"}]
execute if score #edit_cooldown cp.edit_cooldown matches 0 run function cowprac:loadout/save_loadout_do
