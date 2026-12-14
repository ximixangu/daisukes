# Waves: the countdown of every living player in survival or adventure (in creative, zombies don't attack)
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/zombie_tsunami/player

# Every second: new zombies' grace, the ones that don't know where you are find you, riderless mounts go free
scoreboard players add #t daisukes.zt 1
execute if score #t daisukes.zt matches 20.. run function daisukes:modifiers/zombie_tsunami/second
