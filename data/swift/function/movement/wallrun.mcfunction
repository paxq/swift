# Check if the player is touching a wall & off the ground -> apply slow falling (lower gravity?)
scoreboard players set @s swift.wallrun_direction 0
tag @s remove swift.is_wallrunning

execute at @s[nbt={OnGround:0b}] run execute unless block ^-0.6 ^ ^ #swift:not_wallrunable run scoreboard players set @s swift.wallrun_direction -1
execute at @s[nbt={OnGround:0b}] run execute unless block ^0.6 ^ ^ #swift:not_wallrunable run scoreboard players set @s swift.wallrun_direction 1

execute unless score @s swift.wallrun_direction matches 0 run tag @s add swift.is_wallrunning


execute store result score @s swift.temp run data get entity @s Motion[1] 100
# Stop y movement on enter
execute if score @s[tag=swift.is_wallrunning, scores={swift.wallrun_time=0..10}] swift.temp matches ..-1 run function swift:movement/stop_y_drift
# Apply smooth slide on wall
execute if score @s swift.temp matches 0..30 run attribute @s[tag=swift.is_wallrunning] gravity base set 0.015
execute if score @s swift.temp matches 0..20 run attribute @s[tag=swift.is_wallrunning] gravity base set 0.05
execute if score @s swift.temp matches 0..10 run attribute @s[tag=swift.is_wallrunning] gravity base set 0.0

scoreboard players add @s[tag=swift.is_wallrunning] swift.wallrun_time 1

attribute @s[tag=!swift.is_wallrunning] gravity base reset
scoreboard players set @s[tag=!swift.is_wallrunning] swift.wallrun_time 0