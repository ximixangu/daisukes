# Macro: {ray, rd}, a direction and a distance. As a player: along that direction, from rd blocks and 2 closer
# each time, 5 points (ray_step). None comes out within 10 blocks of a player (spot/land)
scoreboard players set #rs daisukes.zt 5
$execute rotated $(ray) 0 positioned ^ ^ ^$(rd) run function daisukes:modifiers/zombie_tsunami/wave/ray_step
