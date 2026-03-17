# Portal Practice pattern: slot-based click detection
# Slots: 3,4,5=arena | 8=mob | 22=start | 12,13,14=cows (loadout is separate chest with signs)
# Only check when chest has items - empty chest would trigger idx=12 (cow plus) = n-1 bug
#
# Slot 8 (mob head) handled first - when empty, run dedicated handler and skip other checks
execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 unless data block ~ ~ ~ Items[{Slot:8b}] as @a[distance=..5,limit=1,sort=nearest] run function cowprac:gui/click_mob
# If slot 8 has item, run normal slot detection for other buttons
execute if data block -1 66 -2 Items[0] run execute in minecraft:overworld positioned -1 66 -2 if data block ~ ~ ~ Items[{Slot:8b}] run function cowprac:gui/main_slots
