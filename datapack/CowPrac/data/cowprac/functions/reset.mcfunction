# Return to lobby (save loadout if editing - from Zero Practice)
execute if score #editing cp.editing matches 1 run function cowprac:loadout/save_loadout

kill @e[tag=cowprac_mob]

tp @a 0 65 0 180 0
execute as @a run spawnpoint @s 0 65 0
gamemode survival @a
effect clear @a
effect give @a minecraft:instant_health 10 1 true
effect give @a minecraft:saturation 10 1 true
clear @a
function cowprac:loadout/enter_lobby

scoreboard players set #state cp.state 0
scoreboard players set #timer cp.timer 0
scoreboard players set #delay cp.delay 0

function cowprac:arena/clear
function cowprac:gui/refresh
function cowprac:loadout/select_loadout
function cowprac:loadout/load_to_chest
