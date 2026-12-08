# Is any crown of court #x loaded? 1 if yes, fails if not
execute as @e[type=minecraft:text_display,tag=daisukes.king_crown] if score @s daisukes.king_id = #x daisukes.king_id run return 1
return fail
