# As a player, at the land spot where a wave member comes out: which one, as they spawn normally there. In the
# Nether, zombified piglins. In the desert (#kind 3), husks (80 %), zombies (19 %) and the odd zombie villager.
# Elsewhere, zombies (95 %) and zombie villagers. Each with whatever it normally carries (armor, weapons, spears,
# babies, chicken jockeys...)
execute if dimension minecraft:the_nether run return run execute summon minecraft:zombified_piglin run function daisukes:modifiers/zombie_tsunami/horde/join_piglin
execute store result score #r daisukes.zt run random value 1..100
execute if score #kind daisukes.zt matches 3 if score #r daisukes.zt matches ..80 run return run execute summon minecraft:husk run function daisukes:modifiers/zombie_tsunami/horde/join
execute if score #kind daisukes.zt matches 3 if score #r daisukes.zt matches ..99 run return run execute summon minecraft:zombie run function daisukes:modifiers/zombie_tsunami/horde/join
execute if score #r daisukes.zt matches ..95 run return run execute summon minecraft:zombie run function daisukes:modifiers/zombie_tsunami/horde/join
execute summon minecraft:zombie_villager run function daisukes:modifiers/zombie_tsunami/horde/join
