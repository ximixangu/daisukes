# As a big standing player, at their feet, every other tick: what they crush walking. Boxes in hundredths of a block
# from the size: half body width 0.3 x size and height 1.8 x size. Plants are inside the body (they don't block);
# leaves and mobs around it (35 hundredths further), otherwise they couldn't get close
scoreboard players operation #w daisukes.km = @s daisukes.km_s
scoreboard players operation #w daisukes.km *= #3 daisukes.km
scoreboard players operation #w daisukes.km /= #10 daisukes.km
scoreboard players operation #h daisukes.km = @s daisukes.km_s
scoreboard players operation #h daisukes.km *= #18 daisukes.km
scoreboard players operation #h daisukes.km /= #10 daisukes.km
execute store result storage daisukes:katamari box.w double 0.01 run scoreboard players get #w daisukes.km
execute store result storage daisukes:katamari box.h double 0.01 run scoreboard players get #h daisukes.km
scoreboard players add #w daisukes.km 35
scoreboard players add #h daisukes.km 35
execute store result storage daisukes:katamari box.w2 double 0.01 run scoreboard players get #w daisukes.km
execute store result storage daisukes:katamari box.h2 double 0.01 run scoreboard players get #h daisukes.km
# Mob box (dx/dy count one block more): d = 2 x w2 - 1 and dy = body height - 1
scoreboard players operation #w daisukes.km *= #2 daisukes.km
scoreboard players remove #w daisukes.km 100
scoreboard players remove #h daisukes.km 135
execute store result storage daisukes:katamari box.d double 0.01 run scoreboard players get #w daisukes.km
execute store result storage daisukes:katamari box.dy double 0.01 run scoreboard players get #h daisukes.km

execute if score #plants daisukes.km matches 1.. if score @s daisukes.km_s >= #plants daisukes.km unless entity @s[gamemode=adventure] run function daisukes:modifiers/katamari/crush/small with storage daisukes:katamari box
execute if score #leaves daisukes.km matches 1.. if score @s daisukes.km_s >= #leaves daisukes.km unless entity @s[gamemode=adventure] run function daisukes:modifiers/katamari/crush/big with storage daisukes:katamari box
execute if score @s daisukes.km_hp matches 1.. run function daisukes:modifiers/katamari/crush/mobs with storage daisukes:katamari box
