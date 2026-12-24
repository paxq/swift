execute as @s[tag=swift.can_double_jump] if score @s swift.jump_release_time matches 1.. if score @s swift.jump_release_time <= @s swift.double_jump_window if predicate swift:is_jumping run function swift:movement/double_jump with entity @s

execute if predicate swift:is_jumping run scoreboard players set @s swift.jump_release_time 0
execute unless predicate swift:is_jumping run scoreboard players add @s swift.jump_release_time 1