tag @s add spi.in_menu

# Create UUID key
function spicymenu:uuid/create_uuid

# Add menu and player to render thread
data modify storage spicymenu:data macro.UUID set from entity @s UUID
$data modify storage spicymenu:data macro.name set from storage spicymenu:data menu[{name:"$(name)"}].name

function spicymenu:menu/add_to_render with storage spicymenu:data macro

# Clean up
data remove storage spicymenu:data macro.UUID
data remove storage spicymenu:data macro.name