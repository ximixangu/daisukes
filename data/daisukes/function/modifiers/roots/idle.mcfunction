# Waiting for the next round. When due, roots come out for everyone on the ground and not riding (those already moving
# dodge them). If someone is jumping or riding, it waits up to 2 s for them, then comes out for whoever it can
scoreboard players remove #wait daisukes.roots 1
execute if score #wait daisukes.roots matches 1.. run return 0
execute store result score #all daisukes.roots if entity @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator]
execute store result score #ready daisukes.roots if entity @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,predicate=daisukes:roots/ready]
execute if score #ready daisukes.roots matches 0 run return 0
execute if score #ready daisukes.roots < #all daisukes.roots if score #wait daisukes.roots matches -39.. run return 0
scoreboard players set #round daisukes.roots 1
scoreboard players set #bound daisukes.roots 0
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,predicate=daisukes:roots/ready] at @s run function daisukes:modifiers/roots/start
