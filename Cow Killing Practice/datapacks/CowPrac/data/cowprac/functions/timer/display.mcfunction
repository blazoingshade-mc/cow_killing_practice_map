# Format: seconds.tenths (e.g. 12.3)
scoreboard players operation #sec cp.temp = #timer cp.timer
scoreboard players operation #sec cp.temp /= #20 cp.temp
scoreboard players operation #tenth cp.temp = #timer cp.timer
scoreboard players operation #tenth cp.temp %= #20 cp.temp
scoreboard players operation #tenth cp.temp *= #5 cp.temp

title @a actionbar [{"text":"Time: ","color":"gray"},{"score":{"name":"#sec","objective":"cp.temp"}},{"text":".","color":"gray"},{"score":{"name":"#tenth","objective":"cp.temp"}},{"text":"s","color":"gray"}]
