# Disable sprinting
function swift:movement/disable_sprint

# Check and execute slide
function swift:movement/slide

# Check and execute wall run
function swift:movement/wallrun

# Check and execute wallkick
kill @e[tag=swift.activate_boost, type=armor_stand]
execute as @s[scores={swift.wallkick_cooldown=..0}] if predicate swift:can_wallkick run function swift:movement/wallkick
scoreboard players remove @s[scores={swift.wallkick_cooldown=1..}] swift.wallkick_cooldown 1