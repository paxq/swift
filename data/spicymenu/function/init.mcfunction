execute unless data storage spicymenu:data config run data modify storage spicymenu:data config set value {}
execute unless data storage spicymenu:data status run data modify storage spicymenu:data status set value 0
execute unless data storage spicymenu:data menu run data modify storage spicymenu:data menu set value {}

# Note: status should be synced to a scoreboard for smoother operations by other datpacks
scoreboard objectives add spicymenu dummy
scoreboard players set #spicymenu.status spicymenu 0