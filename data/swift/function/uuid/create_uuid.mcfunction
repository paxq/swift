data modify storage swift:data macro.uuid_key.UUID set from entity @s UUID
data modify storage swift:data macro.uuid_key.block_1 set from entity @s UUID[0]
data modify storage swift:data macro.uuid_key.block_2 set from entity @s UUID[0]
data modify storage swift:data macro.uuid_key.block_3 set from entity @s UUID[0]
data modify storage swift:data macro.uuid_key.block_4 set from entity @s UUID[0]

function swift:uuid/assign_uuid with storage swift:data macro.uuid_key
data remove storage swift:data macro.uuid_key