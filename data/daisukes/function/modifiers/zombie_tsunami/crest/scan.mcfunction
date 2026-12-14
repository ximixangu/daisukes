# As the wave's player, at the candidate spot (block center). Ground with enough room for the mount and the rider
# (predicate roomy) or three blocks of water (predicate deep). The first one found going down is the one; if not,
# one block lower
execute if predicate daisukes:zombie_tsunami/roomy run return run function daisukes:modifiers/zombie_tsunami/crest/land
execute if predicate daisukes:zombie_tsunami/deep run return run function daisukes:modifiers/zombie_tsunami/crest/sea
scoreboard players remove #s daisukes.zt 1
execute if score #s daisukes.zt matches 1.. positioned ~ ~-1 ~ run function daisukes:modifiers/zombie_tsunami/crest/scan
