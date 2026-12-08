# As the player, at the candidate position.
# Valid spot: air at feet and head, solid ground below (predicate can_spawn). Works in caves, the Nether and the End
execute if predicate daisukes:bone_voyage/can_spawn run return run function daisukes:modifiers/bone_voyage/summon

# Otherwise go down one block and check again
scoreboard players remove #steps daisukes.bone_voyage 1
execute if score #steps daisukes.bone_voyage matches 1.. positioned ~ ~-1 ~ run function daisukes:modifiers/bone_voyage/scan
