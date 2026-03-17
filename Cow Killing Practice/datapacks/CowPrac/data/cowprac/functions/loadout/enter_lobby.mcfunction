# Give loadout to all players - used when entering lobby, world load, or after Save
clear @a
execute as @a at @s run function cowprac:loadout/give_on_lobby
