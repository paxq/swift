# Disable sprinting
function swift:movement/disable_sprint

# Update speed tracker
function swift:movement/speed_tracker/update with entity @s

# Variable jump height
# execute if predicate swift:is_jumping run scoreboard players add @s swift.jump_time 1
# execute as @s[nbt={OnGround:1b}] run scoreboard players set @s swift.jump_time 0
# execute if score @s swift.wallrun_time matches 1 run scoreboard players set @s swift.jump_time 0
# execute if score @s swift.jump_time matches 1..5 run function swift:movement/boost_jump_height with entity @s

# Check and execute slide
function swift:movement/slide

# Check and execute wall run
function swift:movement/wallrun

# Check and execute wallkick
$function swift:movement/remove_boost with storage swift:data playerdata[{UUID:$(UUID)}]
$execute as @s[scores={swift.wallkick_cooldown=..0, swift.wallrun_time=5..}] if predicate swift:can_wallkick run function swift:movement/wallkick with storage swift:data playerdata[{UUID:$(UUID)}]
scoreboard players remove @s[scores={swift.wallkick_cooldown=1..}] swift.wallkick_cooldown 1