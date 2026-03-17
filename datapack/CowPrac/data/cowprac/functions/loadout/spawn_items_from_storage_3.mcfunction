# Spawn each item from storage cowprac:loadout_3 as item entity at player
# Run as @s at @s - each slot: spawn placeholder, modify from storage, tag
execute if data storage cowprac:loadout_3 Items[0] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[0] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[0]
execute if data storage cowprac:loadout_3 Items[0] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[1] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[1] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[1]
execute if data storage cowprac:loadout_3 Items[1] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[2] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[2] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[2]
execute if data storage cowprac:loadout_3 Items[2] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[3] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[3] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[3]
execute if data storage cowprac:loadout_3 Items[3] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[4] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[4] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[4]
execute if data storage cowprac:loadout_3 Items[4] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[5] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[5] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[5]
execute if data storage cowprac:loadout_3 Items[5] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[6] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[6] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[6]
execute if data storage cowprac:loadout_3 Items[6] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[7] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[7] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[7]
execute if data storage cowprac:loadout_3 Items[7] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[8] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[8] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[8]
execute if data storage cowprac:loadout_3 Items[8] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[9] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[9] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[9]
execute if data storage cowprac:loadout_3 Items[9] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[10] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[10] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[10]
execute if data storage cowprac:loadout_3 Items[10] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[11] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[11] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[11]
execute if data storage cowprac:loadout_3 Items[11] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[12] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[12] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[12]
execute if data storage cowprac:loadout_3 Items[12] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[13] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[13] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[13]
execute if data storage cowprac:loadout_3 Items[13] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[14] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[14] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[14]
execute if data storage cowprac:loadout_3 Items[14] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[15] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[15] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[15]
execute if data storage cowprac:loadout_3 Items[15] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[16] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[16] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[16]
execute if data storage cowprac:loadout_3 Items[16] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[17] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[17] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[17]
execute if data storage cowprac:loadout_3 Items[17] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[18] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[18] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[18]
execute if data storage cowprac:loadout_3 Items[18] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[19] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[19] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[19]
execute if data storage cowprac:loadout_3 Items[19] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[20] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[20] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[20]
execute if data storage cowprac:loadout_3 Items[20] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[21] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[21] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[21]
execute if data storage cowprac:loadout_3 Items[21] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[22] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[22] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[22]
execute if data storage cowprac:loadout_3 Items[22] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[23] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[23] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[23]
execute if data storage cowprac:loadout_3 Items[23] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[24] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[24] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[24]
execute if data storage cowprac:loadout_3 Items[24] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[25] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[25] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[25]
execute if data storage cowprac:loadout_3 Items[25] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
execute if data storage cowprac:loadout_3 Items[26] run summon item ~ ~1 ~ {Item:{id:"minecraft:stone",Count:1b},PickupDelay:0}
execute if data storage cowprac:loadout_3 Items[26] run execute as @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] run data modify entity @s Item set from storage cowprac:loadout_3 Items[26]
execute if data storage cowprac:loadout_3 Items[26] run tag @e[type=item,distance=..5,limit=1,sort=nearest,tag=!loadout_done] add loadout_done
