# As a player, at the center of a block of the chosen column, 6 blocks above them: it goes down up to 25 blocks
# looking for where a zombie can come out (scan)
scoreboard players set #s daisukes.zt 25
function daisukes:modifiers/zombie_tsunami/spot/scan
