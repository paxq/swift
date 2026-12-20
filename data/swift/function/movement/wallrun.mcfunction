# Check if the player is touching a wall & off the ground -> apply slow falling (lower gravity?)
tag @s remove swift.is_wallrunning
execute at @s[nbt={OnGround:0b}] run execute unless block ^-1 ^ ^ #air run tag @s add swift.is_wallrunning
execute at @s[nbt={OnGround:0b}] run execute unless block ^1 ^ ^ #air run tag @s add swift.is_wallrunning

effect give @s[tag=swift.is_wallrunning] slow_falling infinite 0 true
effect clear @s[tag=!swift.is_wallrunning] slow_falling