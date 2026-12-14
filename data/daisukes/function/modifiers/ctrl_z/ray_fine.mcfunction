scoreboard players add #fine daisukes.earth 1
execute if score #fine daisukes.earth matches 7.. run return run function daisukes:modifiers/ctrl_z/aim_none
execute positioned ^ ^ ^0.04 unless block ~ ~ ~ #daisukes:ctrl_z/clear run return run function daisukes:modifiers/ctrl_z/aim
execute positioned ^ ^ ^0.04 run function daisukes:modifiers/ctrl_z/ray_fine
