# Like tp/scan, in water (water mobs, or mobs in water that find no land): goes down through water or empty space to
# two water blocks (feet and head, #daisukes:ender_mobs/water) where the mob fits

# Feet and head in water and it fits: jump here. If it doesn't fit, or the head is out of the water, try lower
execute if block ~ ~ ~ #daisukes:ender_mobs/water if block ~ ~1 ~ #daisukes:ender_mobs/water if function daisukes:modifiers/ender_mobs/tp/fits run return run function daisukes:modifiers/ender_mobs/tp/land
execute if block ~ ~ ~ #daisukes:ender_mobs/water run return run function daisukes:modifiers/ender_mobs/tp/down
# Air above the water: keep going down. One block, only in the top levels (down to the feet); lower down, no spot
execute if block ~ ~ ~ #daisukes:ender_mobs/open run return run function daisukes:modifiers/ender_mobs/tp/down
execute if score #h daisukes.em matches 17.. run return run function daisukes:modifiers/ender_mobs/tp/down
return fail
