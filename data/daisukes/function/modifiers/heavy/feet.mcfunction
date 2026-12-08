# As the player, at their feet: the blocks they stand on (#cols), under the center and under the corners (if they land
# on an edge). If none, half a block lower (fences and walls are 1.5 tall). With #do 1, each gets a marker (foot)
execute positioned ~ ~-0.01 ~ align xyz unless block ~ ~ ~ #daisukes:heavy_empty run function daisukes:modifiers/heavy/foot
execute positioned ~0.2999 ~-0.01 ~0.2999 align xyz unless block ~ ~ ~ #daisukes:heavy_empty run function daisukes:modifiers/heavy/foot
execute positioned ~0.2999 ~-0.01 ~-0.2999 align xyz unless block ~ ~ ~ #daisukes:heavy_empty run function daisukes:modifiers/heavy/foot
execute positioned ~-0.2999 ~-0.01 ~0.2999 align xyz unless block ~ ~ ~ #daisukes:heavy_empty run function daisukes:modifiers/heavy/foot
execute positioned ~-0.2999 ~-0.01 ~-0.2999 align xyz unless block ~ ~ ~ #daisukes:heavy_empty run function daisukes:modifiers/heavy/foot
execute if score #cols daisukes.weight matches 0 run function daisukes:modifiers/heavy/feet_low
