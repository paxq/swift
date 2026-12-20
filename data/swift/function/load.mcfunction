say Reloaded!

scoreboard objectives add swift.global dummy

# Create Skill Point Objectives
# strength -> attack damage, dexterity -> attack speed, intelligence -> ability cooldown, defense -> damage reduction, agility -> movement speed
scoreboard objectives add swift.strength dummy
scoreboard objectives add swift.dexerity dummy
scoreboard objectives add swift.intelligence dummy
scoreboard objectives add swift.defense dummy
scoreboard objectives add swift.agility dummy


# Notes / Ideas
# 4v4 Team battle or Solo gamemodes
#
# Each player can equip up to 4 abilities from the following categories (movement, attack, defense, buff / debuff, ultimate)
# Allow players to have control over which abilities they pick via a system similar to Hollow Knight 'charms'
# When a player creates a new character, the character is assigned with a 'type' designation based on the abilities the player primarily chose:
#   (e.g. defense -> tank, attack -> dps, etc)
# Additionally, players are able to assign stat points to the following categories (strength, defense, agility, etc)
#   These stat points further effect a players abilities, as some abilities have stat requirements