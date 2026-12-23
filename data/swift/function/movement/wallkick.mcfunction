# Add vertical motion
data modify storage swift:data macro.temp_motion set from entity @s Motion

$data modify storage swift:data macro.temp_motion[0] set from storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.x
$data modify storage swift:data macro.temp_motion[2] set from storage swift:data playerdata[{UUID:$(UUID)}].speed_tracker.z
data modify storage swift:data macro.temp_motion[1] set value 0.45

# Push to the side
execute store result storage swift:data macro.temp_yaw double 0.017453292519943295 run data get entity @s Rotation[0]
execute store result storage swift:data macro.wallrun_direction int 1 run scoreboard players get @s swift.wallrun_direction

# Calculate X boost (cos(yaw) * direction * strength)
data modify storage swift:data macro.temp_motion[0] set compute default float {type:"minecraft:add",inputs:[{type:"minecraft:mul",inputs:[{type:"minecraft:cos",input:{type:"minecraft:storage",storage:"swift:data",path:"macro.temp_yaw"}}, {type:"minecraft:storage",storage:"swift:data",path:"macro.wallrun_direction"}, -0.3]},{type:"storage",storage:"swift:data",path:"macro.temp_motion[0]"}]}

# Calculate Z boost (sin(yaw) * direction * strength)
data modify storage swift:data macro.temp_motion[2] set compute default float {type:"minecraft:add",inputs:[{type:"minecraft:mul",inputs:[{type:"minecraft:sin",input:{type:"minecraft:storage",storage:"swift:data",path:"macro.temp_yaw"}}, {type:"minecraft:storage",storage:"swift:data",path:"macro.wallrun_direction"}, -0.3]},{type:"storage",storage:"swift:data",path:"macro.temp_motion[2]"}]}

data modify entity @s Motion set from storage swift:data macro.temp_motion


scoreboard players set @s swift.wallkick_cooldown 10

# Clean Up
data modify storage swift:data macro set value {}

# $execute at @s if score @s swift.wallrun_direction matches 1 run summon armor_stand ^0.3 ^ ^-0.1 {Invisible:1b, Tags:["swift.activate_boost", "$(uuid_key)"],equipment:{feet:{id:"minecraft:iron_boots",count:1,components:{"minecraft:enchantments":{"swift:boost":7}}}}}
# $execute at @s if score @s swift.wallrun_direction matches 1 run summon armor_stand ^0.3 ^1.6 ^-0.1 {Invisible:1b, Tags:["swift.activate_boost", "$(uuid_key)"],equipment:{feet:{id:"minecraft:iron_boots",count:1,components:{"minecraft:enchantments":{"swift:boost":20}}}}}
# $execute at @s if score @s swift.wallrun_direction matches -1 run summon armor_stand ^-0.3 ^ ^-0.1 {Invisible:1b, Tags:["swift.activate_boost", "$(uuid_key)"],equipment:{feet:{id:"minecraft:iron_boots",count:1,components:{"minecraft:enchantments":{"swift:boost":7}}}}}
# $execute at @s if score @s swift.wallrun_direction matches -1 run summon armor_stand ^-0.3 ^1.6 ^-0.1 {Invisible:1b, Tags:["swift.activate_boost", "$(uuid_key)"],equipment:{feet:{id:"minecraft:iron_boots",count:1,components:{"minecraft:enchantments":{"swift:boost":20}}}}}