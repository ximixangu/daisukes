advancement revoke @s only daisukes:sleight/place
execute unless predicate daisukes:sleight/active run return 0
# The block just placed (or where the item went) is the first one in front of the eyes
scoreboard players set #ray daisukes.shift 120
execute at @s anchored eyes positioned ^ ^ ^ run function daisukes:modifiers/sleight/ray
