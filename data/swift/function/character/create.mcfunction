# Create and save the new character object under corrosponding save file
execute store result storage swift:data macro.save_slot int 1 run scoreboard players get @s swift.character.save_slot
data modify storage spicymenu:data macro.UUID set from entity @s UUID
function swift:character/save with storage swift:data macro