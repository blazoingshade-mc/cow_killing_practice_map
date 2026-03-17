# Migration: add [Mob] click to sign above main chest (for existing worlds)
setblock -1 67 -2 oak_wall_sign[facing=south]{Text1:'{"text":"Cow Practice","color":"gold"}',Text2:'{"text":"Open chest","color":"gray"}',Text3:'{"text":"[Mob]","color":"gold","clickEvent":{"action":"run_command","value":"function cowprac:gui/cycle_mob_from_sign"}}'}
scoreboard players set #mob_sign_set cp.state 1
