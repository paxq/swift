# # Stop y movement on enter
data modify storage swift:data macro.temp_motion set from entity @s Motion

$data modify storage swift:data macro.temp_motion[0] set from storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.x
$data modify storage swift:data macro.temp_motion[2] set from storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.z
data modify storage swift:data macro.temp_motion[1] set value 0

data modify entity @s Motion set from storage swift:data macro.temp_motion
data remove storage swift:data macro.temp_motion