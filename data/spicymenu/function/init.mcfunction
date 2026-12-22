# Create storage
execute unless data storage spicymenu:data status run data modify storage spicymenu:data status set value 0
execute unless data storage spicymenu:data config run data modify storage spicymenu:data config set value {}
execute unless data storage spicymenu:data config.playerdata run data modify storage spicymenu:data config.playerdata set value []
execute unless data storage spicymenu:data menu run data modify storage spicymenu:data menu set value []
execute unless data storage spicymenu:data render run data modify storage spicymenu:data render set value []

# Note: status should be synced to a scoreboard for smoother operations by other datpacks
scoreboard objectives add spicymenu dummy
scoreboard players set #spicymenu.status spicymenu 0

# Menu object format
# {
#     name: "Menu Name", # The name displayed in the menu container (must be unique)
#     type: "chest", # One of: 'chest', 'inventory', or 'hopper'
#     gui: "namespace:gui/..." # Optional: custom gui item to render
#     buttons: [
#         {
#             text: "Button Text",
#             lore: "Button lore",
#             sprite: "minecraft:grass_block" # Minecraft item resource location
#             index: 0, # Button slot in container
#             type: "function", # One of: 'score', 'menu', 'function'
#             onclick: "namespace:some_function" # Function to run on click
#         }
#     ]
# }

data modify storage spicymenu:data menu set value [{name: "Test Menu", type: "chest", buttons: [{text: "Test Button", lore: [], sprite: "minecraft:iron_sword", index: 0, type: "function", onclick: "spicymenu:debug"}, {text: "Test Button 2", lore: [], sprite: "minecraft:iron_sword", index: 7, type: "function", onclick: "spicymenu:debug"}]}]