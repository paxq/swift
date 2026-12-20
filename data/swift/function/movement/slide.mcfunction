execute as @s if predicate swift:is_sneaking run tag @s add swift.is_sneaking
execute as @s[tag=swift.is_sneaking] unless predicate swift:is_sneaking run tag @s remove swift.is_sneaking

attribute @s[tag=swift.is_sneaking] friction_modifier base set 0.15
attribute @s[tag=swift.is_sneaking] air_drag_modifier base set 0
attribute @s[tag=swift.is_sneaking] jump_strength base set 0.35

attribute @s[tag=!swift.is_sneaking] friction_modifier base reset
attribute @s[tag=!swift.is_sneaking] air_drag_modifier base reset
attribute @s[tag=!swift.is_sneaking] jump_strength base reset