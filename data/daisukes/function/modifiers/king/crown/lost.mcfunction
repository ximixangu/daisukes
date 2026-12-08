# As a crown flying to someone who's gone (dead, disconnected...) or can't wear it: floats where it is. If it was going
# to an heir, the interregnum was already over and next second it looks for another (crown/seek)
execute as @e[tag=daisukes.king_dest,tag=daisukes.king_heir] run function daisukes:modifiers/king/ruler/unheir
execute as @a[tag=daisukes.king_wearer] if score @s daisukes.king_id = #cid daisukes.king_id run function daisukes:modifiers/king/player/unwear
tag @e[tag=daisukes.king_dest] remove daisukes.king_dest
function daisukes:modifiers/king/crown/orphan
