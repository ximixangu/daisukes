# As a player, where they are: their wave arrives. The next one, #gap_min-#gap_max ticks from now
execute store result score @s daisukes.zt run random value 0..999999
scoreboard players operation @s daisukes.zt %= #gap_span daisukes.zt
scoreboard players operation @s daisukes.zt += #gap_min daisukes.zt

# If there was nowhere to stand when its direction was picked (-2, wave/aim), this one doesn't come. On peaceful
# there are no zombies
execute if score @s daisukes.zt_dir matches -2 run return 0
execute store result score #diff daisukes.zt run difficulty
execute if score #diff daisukes.zt matches 0 run return 0

# How many: the first wave brings #size, each wave #grow more, up to #size_max (#n_... in the Nether). And only up to
# filling the horde: #horde_max wave zombies (of any player) within 48 blocks of them
scoreboard players add @s daisukes.zt_n 0
scoreboard players operation #base daisukes.zt = #size daisukes.zt
scoreboard players operation #step daisukes.zt = #grow daisukes.zt
scoreboard players operation #max daisukes.zt = #size_max daisukes.zt
scoreboard players operation #room daisukes.zt = #horde_max daisukes.zt
execute if dimension minecraft:the_nether run function daisukes:modifiers/zombie_tsunami/wave/nether_sizes
scoreboard players operation #count daisukes.zt = @s daisukes.zt_n
scoreboard players operation #count daisukes.zt *= #step daisukes.zt
scoreboard players operation #count daisukes.zt += #base daisukes.zt
scoreboard players operation #count daisukes.zt < #max daisukes.zt
execute store result score #near daisukes.zt if entity @e[tag=daisukes.zt,distance=..48]
scoreboard players operation #room daisukes.zt -= #near daisukes.zt
scoreboard players operation #count daisukes.zt < #room daisukes.zt
execute if score #count daisukes.zt matches ..0 run return 0

# They come out (spawn). If any arrived, the next wave will be bigger
scoreboard players set #spawned daisukes.zt 0
tag @s add daisukes.zt_me
function daisukes:modifiers/zombie_tsunami/wave/spawn
tag @s remove daisukes.zt_me
execute if score #spawned daisukes.zt matches 1.. run scoreboard players add @s daisukes.zt_n 1
