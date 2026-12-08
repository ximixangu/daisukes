# Finds the wall surface in eighth steps (8 steps at most: the end point was already inside). When found, heats the
# point right in front (heat/block)
execute unless predicate daisukes:laser_eyes/open positioned ^ ^ ^-0.125 run return run function daisukes:modifiers/laser_eyes/heat/block
scoreboard players add #dist daisukes.le 1
execute positioned ^ ^ ^0.125 run function daisukes:modifiers/laser_eyes/ray/fine
