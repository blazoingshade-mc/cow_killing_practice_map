# Cow Killing Practice - Initial load
# Scoreboards
scoreboard objectives add cp.timer dummy
scoreboard objectives add cp.state dummy
scoreboard objectives add cp.cowcount dummy
scoreboard objectives add cp.arena dummy
scoreboard objectives add cp.best dummy
scoreboard objectives add cp.index dummy
scoreboard objectives add cp.temp dummy
scoreboard objectives add cp.delay dummy
scoreboard objectives add success dummy
scoreboard objectives add cp.start trigger
scoreboard objectives add cp.reset trigger
scoreboard objectives add cp.loadout dummy
scoreboard objectives add cp.editing dummy
scoreboard objectives add cp.edit_cooldown dummy
scoreboard objectives add cp.mob dummy

# Constants
scoreboard players set #20 cp.temp 20
scoreboard players set #5 cp.temp 5

# Defaults (globals for settings)
scoreboard players set #cowcount cp.cowcount 4
scoreboard players set #arena cp.arena 0
scoreboard players set #mob cp.mob 0
scoreboard players set #state cp.state 0
scoreboard players set #delay cp.delay 0
scoreboard players set #loadout cp.loadout 1
scoreboard players set #edit_cooldown cp.edit_cooldown 0
scoreboard players set @a cp.best 999999

# Setup lobby and arena templates (only once)
execute unless score #init cp.state matches 1 run function cowprac:setup/lobby
execute unless score #init cp.state matches 1 run function cowprac:arena/build_templates
scoreboard players set #init cp.state 1
# Migration: add [Mob] to sign (for existing worlds that had lobby before this was added)
execute unless score #mob_sign_set cp.state matches 1 run function cowprac:setup/add_mob_sign

# Enable triggers
scoreboard players enable @a cp.start
scoreboard players enable @a cp.reset

# Refresh GUI and loadout sign (delayed 10t - ensures chunk/block ready)
schedule function cowprac:gui/refresh 10t
schedule function cowprac:loadout/select_loadout 10t
# Give loadout when world loads (player enters lobby)
schedule function cowprac:loadout/on_world_load 20t
# Face north toward chests (runs once on load; reset also sets spawnpoint with angle)
schedule function cowprac:setup/face_north 15t

tellraw @a [{"text":"Cow Killing Practice","color":"gold","bold":true}]
tellraw @a [{"text":"Open chest to configure. Click [Mob] on sign to cycle mob type. Loadout chest (right): arrows to cycle, [Edit] to modify.","color":"gray"}]
tellraw @a [{"text":"/trigger cp.reset to return to lobby","color":"yellow"}]
