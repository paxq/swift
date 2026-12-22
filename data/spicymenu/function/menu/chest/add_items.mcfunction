$execute as @e[type=chest_minecart, tag=spi.menu, tag=spi.$(uuid_key), limit=1, sort=nearest] run function spicymenu:menu/chest/add_item with storage spicymenu:data render[{UUID:$(UUID)}].menu.buttons[$(item_loop)]

scoreboard players add @s spi.loop 1
execute store result storage spicymenu:data macro.item_loop int 1 run scoreboard players get @s spi.loop
execute unless score @s spi.loop >= @s spi.max_loop run function spicymenu:menu/chest/add_items with storage spicymenu:data macro