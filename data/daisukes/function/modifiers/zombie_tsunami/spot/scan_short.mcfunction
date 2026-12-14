# As a player, at the center of a block 3 above their height: it goes down up to 7 blocks looking for where a
# zombie can come out (scan). For corridors (wave/ray_step)
scoreboard players set #s daisukes.zt 7
function daisukes:modifiers/zombie_tsunami/spot/scan
