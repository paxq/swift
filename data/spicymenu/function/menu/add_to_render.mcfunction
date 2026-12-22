# Add to render thread
$execute unless data storage spicymenu:data render[{UUID:$(UUID)}] run function spicymenu:uuid/create_uuid
$data modify storage spicymenu:data render[{UUID:$(UUID)}].menu set from storage spicymenu:data menu[{name:"$(name)"}]

# Spawn chest
$execute if data storage spicymenu:data menu[{name:"$(name)", type:"chest"}] run function spicymenu:menu/chest/init with storage spicymenu:data render[{UUID:$(UUID)}]