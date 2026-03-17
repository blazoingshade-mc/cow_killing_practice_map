# Dedicated handler for slot 8 (mob head) - runs when slot 8 is empty
# DEBUG: uncomment next line to verify chest detection is firing
# tellraw @a ["",{"text":"[DEBUG] Mob head slot detected","color":"gray"}]
# Clear the taken item from player
clear @s minecraft:player_head 1
# Cycle mob type
function cowprac:gui/mob_cycle
# Refresh chest and update display
function cowprac:gui/refresh
playsound minecraft:ui.button.click master @a ~ ~ ~
