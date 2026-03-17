# Clear the taken item from player (runs as @s = player who clicked)
execute if score idx cp.index matches 0 run clear @s minecraft:grass_block 1
execute if score idx cp.index matches 1 run clear @s minecraft:oak_sapling 1
execute if score idx cp.index matches 2 run clear @s minecraft:acacia_sapling 1
execute if score idx cp.index matches 8 run clear @s minecraft:player_head 1
execute if score idx cp.index matches 10 run clear @s minecraft:red_dye 1
execute if score idx cp.index matches 11 run clear @s minecraft:cow_spawn_egg 1
execute if score idx cp.index matches 12 run clear @s minecraft:lime_dye 1
execute if score idx cp.index matches 22 run clear @s minecraft:nether_star 1

# Handle click: 0,1,2=arena | 8=mob type | 10,11,12=cows | 22=start (loadout is separate chest with signs)
execute if score idx cp.index matches 0 run scoreboard players set #arena cp.arena 0
execute if score idx cp.index matches 1 run scoreboard players set #arena cp.arena 1
execute if score idx cp.index matches 2 run scoreboard players set #arena cp.arena 2
execute if score idx cp.index matches 8 run function cowprac:gui/mob_cycle
execute if score idx cp.index matches 10 run function cowprac:gui/cow_minus
execute if score idx cp.index matches 12 run function cowprac:gui/cow_plus
execute if score idx cp.index matches 22 run function cowprac:start_run

function cowprac:gui/refresh
playsound minecraft:ui.button.click master @a ~ ~ ~
