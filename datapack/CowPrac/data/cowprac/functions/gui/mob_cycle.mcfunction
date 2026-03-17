# Cycle mob type: 0=Cow, 1=Pig, 2=Sheep, 3=Chicken
# Two-phase: compute next in #mob_next, then copy. Prevents 3->0 from being overwritten by 0->1.
execute if score #mob cp.mob matches 0 run scoreboard players set #mob_next cp.temp 1
execute if score #mob cp.mob matches 1 run scoreboard players set #mob_next cp.temp 2
execute if score #mob cp.mob matches 2 run scoreboard players set #mob_next cp.temp 3
execute if score #mob cp.mob matches 3 run scoreboard players set #mob_next cp.temp 0
execute if score #mob_next cp.temp matches 0 run scoreboard players set #mob cp.mob 0
execute if score #mob_next cp.temp matches 1 run scoreboard players set #mob cp.mob 1
execute if score #mob_next cp.temp matches 2 run scoreboard players set #mob cp.mob 2
execute if score #mob_next cp.temp matches 3 run scoreboard players set #mob cp.mob 3
