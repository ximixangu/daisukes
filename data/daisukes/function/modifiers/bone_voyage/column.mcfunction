# Macro {dx: blocks, dz: blocks}
# Starts 7 blocks above the player, in the chosen column and centered on the block, and goes down (16 positions)
scoreboard players set #steps daisukes.bone_voyage 16
$execute positioned ~$(dx) ~7 ~$(dz) align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/bone_voyage/scan
