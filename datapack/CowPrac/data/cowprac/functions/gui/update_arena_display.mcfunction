# Add enchant glow to selected arena (slots 3=plains, 4=forest, 5=acacia)
# Only remove if exists to avoid errors
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 0 run data modify block ~ ~ ~ Items[{Slot:3b}].tag.Enchantments set value [{id:"minecraft:protection",lvl:0s}]
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 0 if data block ~ ~ ~ Items[{Slot:4b}].tag.Enchantments run data remove block ~ ~ ~ Items[{Slot:4b}].tag.Enchantments
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 0 if data block ~ ~ ~ Items[{Slot:5b}].tag.Enchantments run data remove block ~ ~ ~ Items[{Slot:5b}].tag.Enchantments
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 1 if data block ~ ~ ~ Items[{Slot:3b}].tag.Enchantments run data remove block ~ ~ ~ Items[{Slot:3b}].tag.Enchantments
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 1 run data modify block ~ ~ ~ Items[{Slot:4b}].tag.Enchantments set value [{id:"minecraft:protection",lvl:0s}]
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 1 if data block ~ ~ ~ Items[{Slot:5b}].tag.Enchantments run data remove block ~ ~ ~ Items[{Slot:5b}].tag.Enchantments
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 2 if data block ~ ~ ~ Items[{Slot:3b}].tag.Enchantments run data remove block ~ ~ ~ Items[{Slot:3b}].tag.Enchantments
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 2 if data block ~ ~ ~ Items[{Slot:4b}].tag.Enchantments run data remove block ~ ~ ~ Items[{Slot:4b}].tag.Enchantments
execute in minecraft:overworld positioned -1 66 -2 if score #arena cp.arena matches 2 run data modify block ~ ~ ~ Items[{Slot:5b}].tag.Enchantments set value [{id:"minecraft:protection",lvl:0s}]
