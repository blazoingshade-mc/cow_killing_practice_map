# Start practice - actual logic (called only when in lobby)
# Cancel edit mode if editing (arrows or START cancel edit)
execute if score #editing cp.editing matches 1 run function cowprac:loadout/cancel_edit

# Set state = playing
scoreboard players set #state cp.state 1

# Reset timer
scoreboard players set #timer cp.timer 0

# Build arena
function cowprac:arena/clear
execute if score #arena cp.arena matches 0 run function cowprac:arena/plains
execute if score #arena cp.arena matches 1 run function cowprac:arena/forest
execute if score #arena cp.arena matches 2 run function cowprac:arena/acacia

# Teleport player to arena center (Y 66 = above grass surface, arena ground is Y 64)
tp @s 0 66 100 180 0
spawnpoint @s 0 66 100

# Prepare player (loadout already given in lobby)
gamemode survival @s
effect clear @s
effect give @s minecraft:instant_health 10 1 true
effect give @s minecraft:saturation 10 1 true

# Spawn cows
function cowprac:cows/spawn

# Start
title @s times 0 20 10
title @s title [{"text":"GO!","color":"green","bold":true}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~
