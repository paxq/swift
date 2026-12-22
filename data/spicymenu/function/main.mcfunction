# Render thread
execute as @a[tag=spi.in_menu] run function spicymenu:menu/render

# Check for menu input
execute as @a if items entity @s player.cursor *[custom_data~{button_type:"function"}] run function spicymenu:menu/handle_input with entity @s Inventory[{components:{"minecraft:custom_data":{button_type:"function"}}}].components."minecraft:custom_data"

# Remove gui items
execute as @e[type=item, nbt={Item:{components:{"minecraft:custom_data":{gui_item:1b}}}}] run kill @s
clear @a *[custom_data~{gui_item:1b}]