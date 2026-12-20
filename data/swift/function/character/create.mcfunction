# Recieve menu output via spicymenu storage (access with player uuid)
data modify storage swift:data macro.new_character_data set from storage spicymenu:
# Create and save the new character object under corrosponding save file
function swift:character/save with storage swift:data macro