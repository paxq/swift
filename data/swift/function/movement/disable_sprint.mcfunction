execute store result score #swift.player_hunger swift.global run data get entity @s foodLevel
execute if score #swift.player_hunger swift.global matches 7.. run effect give @s hunger 5 255 true
execute if score #swift.player_hunger swift.global matches 2..6 run effect clear @s hunger
execute if score #swift.player_hunger swift.global matches ..1 run effect give @s saturation 1 3 true