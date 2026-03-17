# Countdown after finish, then return to lobby
scoreboard players remove #delay cp.delay 1
execute if score #delay cp.delay matches 0 run function cowprac:reset
