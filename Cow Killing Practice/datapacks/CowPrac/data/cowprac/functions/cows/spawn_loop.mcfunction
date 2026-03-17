# Spawn one mob above arena (Y 75), type from #mob: 0=Cow, 1=Pig, 2=Sheep, 3=Chicken
execute if score #mob cp.mob matches 0 run summon cow 0 75 100 {Tags:["cowprac_mob"]}
execute if score #mob cp.mob matches 1 run summon pig 0 75 100 {Tags:["cowprac_mob"]}
execute if score #mob cp.mob matches 2 run summon sheep 0 75 100 {Tags:["cowprac_mob"]}
execute if score #mob cp.mob matches 3 run summon chicken 0 75 100 {Tags:["cowprac_mob"]}
scoreboard players remove #spawn cp.temp 1
execute if score #spawn cp.temp matches 1.. run function cowprac:cows/spawn_loop
