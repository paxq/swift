# Wallkick
execute at @s if score @s swift.wallrun_direction matches 1 run summon armor_stand ^0.3 ^ ^-0.1 {Invisible:1b, Tags:["swift.activate_boost"],equipment:{feet:{id:"minecraft:iron_boots",count:1,components:{"minecraft:enchantments":{"swift:boost":1}}}}}
execute at @s if score @s swift.wallrun_direction matches -1 run summon armor_stand ^-0.3 ^ ^-0.1 {Invisible:1b, Tags:["swift.activate_boost"],equipment:{feet:{id:"minecraft:iron_boots",count:1,components:{"minecraft:enchantments":{"swift:boost":1}}}}}
scoreboard players set @s swift.wallkick_cooldown 10