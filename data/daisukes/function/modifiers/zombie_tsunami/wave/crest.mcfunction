# As the wave's player (Overworld, a wave with a front, from wave #crest_from on): if someone still fits in the
# horde, with a #crest_chance % chance a rider arrives at the front, mid-front (crest_try): a zombie with an iron
# spear on a zombie horse, in the desert a husk on a camel husk, and in water a drowned with a trident on a zombie
# nautilus. Like the ones that spawn normally
execute unless score #spawned daisukes.zt < #room daisukes.zt run return 0
execute store result score #r daisukes.zt run random value 1..100
execute if score #r daisukes.zt > #crest_chance daisukes.zt run return 0
scoreboard players set #ok daisukes.zt 0
scoreboard players set #tries daisukes.zt 4
function daisukes:modifiers/zombie_tsunami/wave/crest_try
