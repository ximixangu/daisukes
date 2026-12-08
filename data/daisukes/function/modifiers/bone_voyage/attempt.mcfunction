# One try: a random column (X and Z) inside a square of 32 blocks to each side of the player
execute store result storage daisukes:temp bone_voyage.dx int 1 run random value -32..32
execute store result storage daisukes:temp bone_voyage.dz int 1 run random value -32..32
function daisukes:modifiers/bone_voyage/column with storage daisukes:temp bone_voyage

# If no skeleton came out, try again until the tries run out
scoreboard players remove #tries daisukes.bone_voyage 1
execute if score #spawned daisukes.bone_voyage matches 0 if score #tries daisukes.bone_voyage matches 1.. run function daisukes:modifiers/bone_voyage/attempt
