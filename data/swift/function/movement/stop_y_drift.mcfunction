# # Stop y movement on enter
# # $execute as @s[scores={swift.wallrun_time=0}, tag=swift.is_wallrunning] at @s run summon block_display ~ ~ ~ {Tags:["$(uuid_key)", "swift.stop_wallrun_y_drift"]}
# # $data modify entity @e[type=block_display, limit=1, tag=swift.stop_wallrun_y_drift, tag=$(uuid_key)] Rotation set from entity @s Rotation
# # $tp @s @e[type=block_display, limit=1, tag=swift.stop_wallrun_y_drift, tag=$(uuid_key)]
# # $kill @e[type=block_display, tag=swift.stop_wallrun_y_drift, tag=$(uuid_key)]

# execute if score @s swift.temp matches ..-30 run attribute @s gravity base set -2
# execute if score @s swift.temp matches ..-20 run attribute @s gravity base set -1
# execute if score @s swift.temp matches ..-10 run attribute @s gravity base set -0.5
# execute if score @s swift.temp matches ..-5 run attribute @s gravity base set -0.1
# execute if score @s swift.temp matches ..-2 run attribute @s gravity base set -0.01
