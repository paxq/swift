# Disable sprinting
function swift:movement/disable_sprint

# Update speed tracker
function swift:movement/speed_tracker/update with entity @s

# Double jump
tag @s remove swift.can_double_jump
tag @s[nbt={OnGround:1b}] add swift.can_double_jump
tag @s[tag=swift.is_wallrunning] add swift.can_double_jump
tag @s[scores={swift.jump_count=1..}] add swift.can_double_jump

scoreboard players operation @s[tag=swift.can_double_jump, scores={swift.jump_count=..0}] swift.jump_count = @s swift.max_jump_count
function swift:movement/check_for_double_jump

# Check and execute slide
function swift:movement/slide

# Check and execute wall run
function swift:movement/wallrun

# Check and execute wallkick
$function swift:movement/remove_boost with storage swift:data playerdata[{UUID:$(UUID)}]
$execute as @s[scores={swift.wallkick_cooldown=..0, swift.wallrun_time=5..}] if predicate swift:can_wallkick run function swift:movement/wallkick with storage swift:data playerdata[{UUID:$(UUID)}]
scoreboard players remove @s[scores={swift.wallkick_cooldown=1..}] swift.wallkick_cooldown 1