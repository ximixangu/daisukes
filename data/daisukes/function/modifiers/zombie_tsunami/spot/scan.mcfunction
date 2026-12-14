# As a player, at the candidate spot (block center, on the ground). Land: two blocks you can walk through and solid
# ground below (predicate land). Water, Overworld only: two blocks of water (predicate water). The first one found
# going down is the one, wherever it is (land, water); if not, one block lower
execute if predicate daisukes:zombie_tsunami/land run return run function daisukes:modifiers/zombie_tsunami/spot/land
execute if predicate daisukes:zombie_tsunami/water unless dimension minecraft:the_nether unless dimension minecraft:the_end run return run function daisukes:modifiers/zombie_tsunami/spot/water
scoreboard players remove #s daisukes.zt 1
execute if score #s daisukes.zt matches 1.. positioned ~ ~-1 ~ run function daisukes:modifiers/zombie_tsunami/spot/scan
