# As a player: two random candidates, one blue and one red. The next pair in #every.
# The blue one carries the dimension (to put the vault's blocks back in the right place)
scoreboard players operation @s daisukes.we_t = #every_t daisukes.we
scoreboard players add #next daisukes.we 1
data remove storage daisukes:world_edit dim
execute if dimension minecraft:overworld run data modify storage daisukes:world_edit dim set value "minecraft:overworld"
execute if dimension minecraft:the_nether run data modify storage daisukes:world_edit dim set value "minecraft:the_nether"
execute if dimension minecraft:the_end run data modify storage daisukes:world_edit dim set value "minecraft:the_end"
# With the Fahare plugin the game is in fahare:overworld (without Fahare this line fails and does nothing)
execute if dimension fahare:overworld run data modify storage daisukes:world_edit dim set value "fahare:overworld"
execute unless data storage daisukes:world_edit dim run data modify storage daisukes:world_edit dim set from entity @s Dimension
execute as @e[type=minecraft:marker,tag=daisukes.we_cand,sort=random,limit=1] at @s run function daisukes:modifiers/world_edit/box/blue
execute as @e[type=minecraft:marker,tag=daisukes.we_cand,sort=random,limit=1] at @s run function daisukes:modifiers/world_edit/box/red
scoreboard players add #live daisukes.we 2
