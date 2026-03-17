# Refresh chest - items with display names (slot-based detection)
#
# ITEM FORMAT (each item is one compound in the list):
#   Slot:Xb     - Chest slot 0-26 (0=top-left, 8=top-right, 9=second row left, ...)
#   id:"..."    - Item ID (e.g. "minecraft:grass_block")
#   Count:1b    - Stack size
#   tag:{...}   - Optional NBT (display, enchantments, custom data, etc.)
#
# DISPLAY TAG for custom names:
#   tag:{display:{Name:'{"text":"Your Text","color":"red","italic":false}'}}
#   Colors: white, red, green, blue, yellow, gold, dark_green, gray, etc.
#   Add "bold":true for bold. Use "italic":false to avoid gray italic.
#
# LORE (extra lines under the name):
#   tag:{display:{Name:'...',Lore:['{"text":"Line 1","italic":false}','{"text":"Line 2","italic":false}']}}
data modify storage cowprac:gui items set value [{Slot:3b,id:"minecraft:grass_block",Count:1b,tag:{display:{Name:'{"text":"Plains","color":"green","italic":false}'}}},{Slot:4b,id:"minecraft:oak_sapling",Count:1b,tag:{display:{Name:'{"text":"Forest","color":"dark_green","italic":false}'}}},{Slot:5b,id:"minecraft:acacia_sapling",Count:1b,tag:{display:{Name:'{"text":"Acacia","color":"gold","italic":false}'}}},{Slot:8b,id:"minecraft:player_head",Count:1b,tag:{SkullOwner:"MHF_Cow",display:{Name:'{"text":"Mob: Cow","color":"gray","italic":false}'}}},{Slot:22b,id:"minecraft:nether_star",Count:1b,tag:{display:{Name:'{"text":"START","color":"yellow","bold":true,"italic":false}'}}},{Slot:12b,id:"minecraft:red_dye",Count:1b,tag:{display:{Name:'{"text":"Cows -","color":"red","italic":false}'}}},{Slot:13b,id:"minecraft:cow_spawn_egg",Count:1b,tag:{display:{Name:'{"text":"Cows: 3","color":"gray","italic":false}'}}},{Slot:14b,id:"minecraft:lime_dye",Count:1b,tag:{display:{Name:'{"text":"Cows +","color":"green","italic":false}'}}}]
execute in minecraft:overworld positioned -1 66 -2 run data modify block ~ ~ ~ Items set value []
execute in minecraft:overworld positioned -1 66 -2 run data modify block ~ ~ ~ Items set from storage cowprac:gui items
function cowprac:gui/update_cow_display
function cowprac:gui/update_arena_display
function cowprac:gui/update_mob_display
