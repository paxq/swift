say Reloaded!

scoreboard objectives add swift.global dummy
scoreboard objectives add swift.temp dummy
scoreboard objectives add swift.loop dummy

# Save system objectives
scoreboard objectives add swift.character.save_slot dummy

# Movement objectives
scoreboard objectives add swift.double_jump_window dummy
scoreboard players set @a swift.double_jump_window 10
scoreboard objectives add swift.jump_release_time dummy
scoreboard objectives add swift.max_jump_count dummy
scoreboard objectives add swift.jump_count dummy
scoreboard players set @a swift.max_jump_count 0
scoreboard players operation @a swift.jump_count = @a swift.max_jump_count

scoreboard objectives add swift.wallrun_time dummy
scoreboard players set @a swift.wallrun_time 0
scoreboard objectives add swift.wallrun_direction dummy
scoreboard players set @a swift.wallrun_direction 0
scoreboard objectives add swift.wallkick_cooldown dummy
scoreboard players set @a swift.wallkick_cooldown 0

# Create Skill Point Objectives
# strength -> attack damage, dexterity -> attack speed, intelligence -> ability cooldown, defense -> damage reduction, agility -> movement speed
scoreboard objectives add swift.strength dummy
scoreboard objectives add swift.dexerity dummy
scoreboard objectives add swift.intelligence dummy
scoreboard objectives add swift.defense dummy
scoreboard objectives add swift.agility dummy

# Create storage
execute unless data storage swift:data playerdata run data modify storage swift:data playerdata set value []
execute unless data storage swift:data config run data modify storage swift:data config set value {}
execute unless data storage swift:data macro run data modify storage swift:data macro set value {}

# Setup base player state
execute as @a run attribute @s movement_speed base set 0.15
execute as @a run attribute @s sneaking_speed base set 0.95

execute as @a run function swift:uuid/create_uuid

# Init Speed Tracker (for movement)
function swift:movement/speed_tracker/init

# Menu Draft (Character Creation)
# Container is created to render menu
# Contents are added to menu based on storage data
# Player selects character menu (4 character slots)
#   > select abilities -> clicking on an ability will open a menu of abilities to choose from (grey out already selected)
#   > assign stat points -> allocation buttons add / subtract points
#   > choose weapon -> select weapon from new menu
#   > etc
# Player submits or returns back to main menu
#   > On submit -> function takes container contents and converts it to storage
#   > On exit -> calls for last menu to be rendered


# Notes / Ideas
# 4v4 Team battle or Solo gamemodes
#
# Each player can equip up to 4 abilities from the following categories (movement, attack, defense, buff / debuff, ultimate)
# Allow players to have control over which abilities they pick via a system similar to Hollow Knight 'charms'
# When a player creates a new character, the character is assigned with a 'type' designation based on the abilities the player primarily chose:
#   (e.g. defense -> tank, attack -> dps, etc)
# Additionally, players are able to assign stat points to the following categories (strength, defense, agility, etc)
#   These stat points further effect a players abilities, as some abilities have stat requirements