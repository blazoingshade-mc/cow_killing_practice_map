# Update slot 8 (mob type) - display name and skull texture
execute in minecraft:overworld positioned -1 66 -2 if score #mob cp.mob matches 0 run data modify block ~ ~ ~ Items[{Slot:8b}].tag.display.Name set value '{"text":"Mob: Cow","color":"gray","italic":false}'
execute in minecraft:overworld positioned -1 66 -2 if score #mob cp.mob matches 0 run data modify block ~ ~ ~ Items[{Slot:8b}].tag.SkullOwner set value "MHF_Cow"
execute in minecraft:overworld positioned -1 66 -2 if score #mob cp.mob matches 1 run data modify block ~ ~ ~ Items[{Slot:8b}].tag.display.Name set value '{"text":"Mob: Pig","color":"gray","italic":false}'
execute in minecraft:overworld positioned -1 66 -2 if score #mob cp.mob matches 1 run data modify block ~ ~ ~ Items[{Slot:8b}].tag.SkullOwner set value "MHF_Pig"
execute in minecraft:overworld positioned -1 66 -2 if score #mob cp.mob matches 2 run data modify block ~ ~ ~ Items[{Slot:8b}].tag.display.Name set value '{"text":"Mob: Sheep","color":"gray","italic":false}'
execute in minecraft:overworld positioned -1 66 -2 if score #mob cp.mob matches 2 run data modify block ~ ~ ~ Items[{Slot:8b}].tag.SkullOwner set value "MHF_Sheep"
execute in minecraft:overworld positioned -1 66 -2 if score #mob cp.mob matches 3 run data modify block ~ ~ ~ Items[{Slot:8b}].tag.display.Name set value '{"text":"Mob: Chicken","color":"gray","italic":false}'
execute in minecraft:overworld positioned -1 66 -2 if score #mob cp.mob matches 3 run data modify block ~ ~ ~ Items[{Slot:8b}].tag.SkullOwner set value "MHF_Chicken"
