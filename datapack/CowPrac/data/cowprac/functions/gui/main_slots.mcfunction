# Slot detection for arena, start, cows - only runs when slot 8 (mob) has item
scoreboard players set idx cp.index -2

execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 unless data block ~ ~ ~ Items[{Slot:3b}] run scoreboard players set idx cp.index 0
execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 unless data block ~ ~ ~ Items[{Slot:4b}] run scoreboard players set idx cp.index 1
execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 unless data block ~ ~ ~ Items[{Slot:5b}] run scoreboard players set idx cp.index 2
execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 unless data block ~ ~ ~ Items[{Slot:22b}] run scoreboard players set idx cp.index 22
execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 unless data block ~ ~ ~ Items[{Slot:12b}] run scoreboard players set idx cp.index 10
execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 unless data block ~ ~ ~ Items[{Slot:13b}] run scoreboard players set idx cp.index 11
execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 unless data block ~ ~ ~ Items[{Slot:14b}] run scoreboard players set idx cp.index 12

# Run click_event AS the nearest player to chest (so start_run's tp @s works)
execute if score idx cp.index matches -1.. in minecraft:overworld positioned -1 66 -2 as @a[distance=..5,limit=1,sort=nearest] run function cowprac:gui/click_event
