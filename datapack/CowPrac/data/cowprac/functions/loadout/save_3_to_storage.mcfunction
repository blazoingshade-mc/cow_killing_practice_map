# Copy loadout chest (3 66 -2) to storage via temp block - 1.16.1 compatible
setblock 0 250 0 chest
data modify block 0 250 0 Items set from block 3 66 -2 Items
data modify storage cowprac:loadout_3 Items set from block 0 250 0 Items
setblock 0 250 0 air
