execute store result score @s speed.x run data get entity @s Pos[0] 32
execute store result score @s speed.z run data get entity @s Pos[2] 32

scoreboard players operation @s speed.dx = @s speed.x
scoreboard players operation @s speed.dx -= @s speed.x.prev

scoreboard players operation @s speed.dz = @s speed.z
scoreboard players operation @s speed.dz -= @s speed.z.prev

$execute store result storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.x double 0.03125 run scoreboard players get @s speed.dx
$execute store result storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.z double 0.03125 run scoreboard players get @s speed.dz

scoreboard players operation @s speed.x.prev = @s speed.x
scoreboard players operation @s speed.z.prev = @s speed.z