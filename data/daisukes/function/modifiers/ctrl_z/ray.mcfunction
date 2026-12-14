scoreboard players add #step daisukes.earth 1
execute if score #step daisukes.earth matches 26.. run return run function daisukes:modifiers/ctrl_z/aim_none
# Hits something: one step back and slowly forward (so it doesn't skip a block's corner)
execute unless block ~ ~ ~ #daisukes:ctrl_z/clear positioned ^ ^ ^-0.2 run return run function daisukes:modifiers/ctrl_z/ray_back
execute positioned ^ ^ ^0.2 run function daisukes:modifiers/ctrl_z/ray
