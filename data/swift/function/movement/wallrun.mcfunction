# Check if the player is touching a wall & off the ground -> apply slow falling (lower gravity?)
tag @s remove swift.is_wallrunning
scoreboard players set @s swift.wallrun_direction 0

execute at @s[nbt={OnGround:0b}] run execute unless block ^-0.4 ^ ^ #air run scoreboard players set @s swift.wallrun_direction -1
execute at @s[nbt={OnGround:0b}] run execute unless block ^0.4 ^ ^ #air run scoreboard players set @s swift.wallrun_direction 1

execute unless score @s swift.wallrun_direction matches 0 run tag @s add swift.is_wallrunning

effect give @s[tag=swift.is_wallrunning] slow_falling infinite 0 true
effect clear @s[tag=!swift.is_wallrunning] slow_falling