# "Inventory" only has the occupied slots of the main inventory (0-35): its length is the number of full slots
execute as @e[type=minecraft:player,gamemode=!spectator] store result score @s daisukes.inv_weight run data get entity @s Inventory
execute as @e[type=minecraft:player,gamemode=!spectator] run function daisukes:modifiers/inv_weight/slow
