# Boost jump height: add motion
data modify storage swift:data macro.temp_motion set from entity @s Motion

$data modify storage swift:data macro.temp_motion[0] set from storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.x
$data modify storage swift:data macro.temp_motion[2] set from storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.z

scoreboard players set #boost swift.temp 3
execute store result score #y swift.temp run data get entity @s Motion[1] 100
execute store result storage swift:data macro.temp_motion[1] double 0.01 run scoreboard players operation #y swift.temp += #boost swift.temp

data modify entity @s Motion set from storage swift:data macro.temp_motion
data remove storage swift:data macro.temp_motion