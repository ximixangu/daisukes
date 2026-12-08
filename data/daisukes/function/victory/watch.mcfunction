# Every tick while the challenge runs (start of engine/tick): did the Ender Dragon die? -> victory/start
#  1. Someone killed it: the victory/dragon_killed advancement set #slain
#  2. It died with no player getting the credit (beds, /kill...): @e only finds living entities and a dying dragon
#     stays at 0 health during its animation, so it "disappears" from @e. While someone alive is within 192 blocks
#     of the End center the island stays loaded: if the dragon disappears then, it wasn't unloaded, it died
execute if score #slain daisukes.victory matches 1 run function daisukes:victory/start

execute store result score #arena daisukes.victory in minecraft:the_end if entity @e[type=minecraft:player,x=0,y=128,z=0,distance=..192]
execute store result score #dragons daisukes.victory in minecraft:the_end if entity @e[type=minecraft:ender_dragon,distance=0..]
execute if score #arena daisukes.victory matches 1.. if score #dragons daisukes.victory < #dragons_before daisukes.victory run function daisukes:victory/start

# Only compare with the previous tick if someone was already on the island (otherwise the dragon may still be loading)
scoreboard players set #dragons_before daisukes.victory 0
execute if score #arena daisukes.victory matches 1.. run scoreboard players operation #dragons_before daisukes.victory = #dragons daisukes.victory
