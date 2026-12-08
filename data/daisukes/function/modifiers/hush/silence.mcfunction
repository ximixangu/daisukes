# 4 s of silence: the bar empties while it counts
scoreboard players set #phase daisukes.hush 2
scoreboard players set #time daisukes.hush 80
scoreboard players reset @a daisukes.hush_still
tag @a remove daisukes.hush_caught
bossbar set daisukes:hush max 80
bossbar set daisukes:hush value 80
