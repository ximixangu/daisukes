# 20-tick clock: each player runs their second (mined blocks and the attribute check) on their own tick
# (daisukes.km_ph). Crushing, every other tick
scoreboard players add #clock daisukes.km 1
execute if score #clock daisukes.km matches 20.. run scoreboard players set #clock daisukes.km 0
scoreboard players operation #odd daisukes.km = #clock daisukes.km
scoreboard players operation #odd daisukes.km %= #2 daisukes.km
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/katamari/player
