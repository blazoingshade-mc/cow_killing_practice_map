# If no cows left, finish (check before timer so we don't add extra tick)
execute in minecraft:overworld unless entity @e[tag=cowprac_mob] run function cowprac:finish
