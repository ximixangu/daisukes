# As the segment the player already had on the square where the newest goes: it becomes the newest and, until they fully
# leave it again, doesn't hurt
scoreboard players operation @s daisukes.sn_seq = #seq daisukes.sn
tag @s remove daisukes.sn_armed
tag @s add daisukes.sn_fresh
