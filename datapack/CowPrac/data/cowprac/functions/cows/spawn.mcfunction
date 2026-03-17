# Spawn cows in arena - uses #cowcount - 1 (exclude the display spawn egg in chest)
# Summon all cows above arena (Y 75), then spread across full 21x21 grid onto surface
scoreboard players operation #spawn cp.temp = #cowcount cp.cowcount
scoreboard players remove #spawn cp.temp 1
execute if score #spawn cp.temp matches 1.. run function cowprac:cows/spawn_loop
# Spread cows to surface, under Y 70 to avoid tree tops (acacia arena)
spreadplayers 0 100 0 10 under 70 false @e[tag=cowprac_mob]
