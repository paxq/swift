scoreboard players remove @s swift.jump_count 1

# Add upward motion
data modify storage swift:data macro.temp_motion set from entity @s Motion
execute store result storage swift:data macro.temp_yaw double 0.017453292519943295 run data get entity @s Rotation[0]
execute store result storage swift:data macro.temp_pitch double 0.017453292519943295 run data get entity @s Rotation[1]

$data modify storage swift:data macro.temp_motion[0] set from storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.x
$data modify storage swift:data macro.temp_motion[2] set from storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.z

data modify storage swift:data macro.temp_motion[1] set value 0.6

# Calculate pitch multiplier cos(pitch)
data modify storage swift:data macro.pitch_multiplier set compute default float {type:"minecraft:cos",input:{type:"minecraft:storage",storage:"swift:data",path:"macro.temp_pitch"}}

# Calculate X boost (sin(yaw) * strength * pitch multiplier)
data modify storage swift:data macro.temp_motion[0] set compute default float {type:"minecraft:add",inputs:[{type:"minecraft:mul",inputs:[{type:"minecraft:sin",input:{type:"minecraft:storage",storage:"swift:data",path:"macro.temp_yaw"}},{type:"minecraft:storage",storage:"swift:data",path:"macro.pitch_multiplier"}, -1.0, 0.4]},{type:"storage",storage:"swift:data",path:"macro.temp_motion[0]"}]}

# Calculate Z boost (cos(yaw) * strength * pitch multiplier)
data modify storage swift:data macro.temp_motion[2] set compute default float {type:"minecraft:add",inputs:[{type:"minecraft:mul",inputs:[{type:"minecraft:cos",input:{type:"minecraft:storage",storage:"swift:data",path:"macro.temp_yaw"}},{type:"minecraft:storage",storage:"swift:data",path:"macro.pitch_multiplier"}, 0.4]},{type:"storage",storage:"swift:data",path:"macro.temp_motion[2]"}]}

data modify entity @s Motion set from storage swift:data macro.temp_motion
data modify storage swift:data macro set value {}