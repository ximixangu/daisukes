# As a crown worn by someone who's gone (dead, disconnected, spectator): floats where it is
execute as @a[tag=daisukes.king_wearer] if score @s daisukes.king_id = #cid daisukes.king_id run function daisukes:modifiers/king/player/unwear
function daisukes:modifiers/king/crown/orphan
