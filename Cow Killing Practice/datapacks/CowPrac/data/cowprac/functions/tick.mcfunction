# Main tick - only run GUI when in lobby
execute if score #state cp.state matches 0 run function cowprac:gui/main

# Check if all cows dead -> finish (before timer so last tick doesn't count)
execute if score #state cp.state matches 1 run function cowprac:cows/check

# Run timer when playing
execute if score #state cp.state matches 1 run function cowprac:timer/tick

# Finish delay -> return to lobby
execute if score #state cp.state matches 2 run function cowprac:finish_delay

# Trigger: start
execute as @a[scores={cp.start=1..}] run function cowprac:start
scoreboard players set @a[scores={cp.start=1..}] cp.start 0
scoreboard players enable @a cp.start

# Trigger: reset
execute as @a[scores={cp.reset=1..}] run function cowprac:reset
scoreboard players set @a[scores={cp.reset=1..}] cp.reset 0
scoreboard players enable @a cp.reset

# Edit cooldown: decrement so Save is only active after 2 seconds
execute if score #edit_cooldown cp.edit_cooldown matches 1.. run scoreboard players remove #edit_cooldown cp.edit_cooldown 1

# Loadout edit: switch to creative (tick runs as server = has gamemode permission)
execute if entity @a[tag=cowprac_want_creative] run gamemode creative @a[tag=cowprac_want_creative]
tag @a[tag=cowprac_want_creative] remove cowprac_want_creative

# Loadout save: switch to survival
execute if entity @a[tag=cowprac_want_survival] run gamemode survival @a[tag=cowprac_want_survival]
tag @a[tag=cowprac_want_survival] remove cowprac_want_survival
