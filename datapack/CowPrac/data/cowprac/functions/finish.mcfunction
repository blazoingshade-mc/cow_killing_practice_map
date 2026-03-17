# All cows dead - stop timer, show results, return to lobby after delay
scoreboard players set #state cp.state 2
scoreboard players set #delay cp.delay 40

# Check best time (run for each player)
execute as @a store result score @s cp.temp run scoreboard players get #timer cp.timer
execute as @a if score @s cp.temp < @s cp.best run scoreboard players operation @s cp.best = @s cp.temp
execute as @a if score @s cp.temp < @s cp.best run tellraw @a [{"text":"New best time! ","color":"gold"},{"selector":"@s"},{"text":" got a new record!","color":"gold"}]

# Display time (ticks -> seconds.tenths)
scoreboard players operation #sec cp.temp = #timer cp.timer
scoreboard players operation #sec cp.temp /= #20 cp.temp
scoreboard players operation #tenth cp.temp = #timer cp.timer
scoreboard players operation #tenth cp.temp %= #20 cp.temp
scoreboard players operation #tenth cp.temp *= #5 cp.temp

title @a times 0 60 20
title @a title [{"text":"Complete!","color":"green"}]
title @a subtitle {"text":"","extra":[{"score":{"name":"#sec","objective":"cp.temp"}},{"text":" sec "},{"score":{"name":"#tenth","objective":"cp.temp"}},{"text":" tenths"}]}
playsound minecraft:entity.player.levelup master @a ~ ~ ~
