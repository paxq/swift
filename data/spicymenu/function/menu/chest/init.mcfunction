$summon chest_minecart ~ ~1 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Tags:["spi.menu", "spi.$(uuid_key)"]}
$data modify entity @e[type=chest_minecart, tag=spi.menu, tag=spi.$(uuid_key), limit=1, sort=nearest] CustomName set from storage spicymenu:data render[{UUID:$(UUID)}].menu.name

# Setup loop
scoreboard objectives add spi.loop dummy
scoreboard objectives add spi.max_loop dummy
scoreboard players set @s spi.loop 0
$execute store result score @s spi.max_loop run data get storage spicymenu:data render[{UUID:$(UUID)}].menu.buttons

data modify storage spicymenu:data macro.UUID set from entity @s UUID
$data modify storage spicymenu:data macro.uuid_key set value "$(uuid_key)"
execute store result storage spicymenu:data macro.item_loop int 1 run scoreboard players get @s spi.loop

function spicymenu:menu/chest/add_items with storage spicymenu:data macro