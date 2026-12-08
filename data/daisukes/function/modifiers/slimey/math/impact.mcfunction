# As a player who fell #h centimeters: #V (hundred-thousandths) and #vy (ten-thousandths), the speed they leave upward
# with. The fall, in hundred-thousandths: each tick it moves u and then u = (u + g) x 0.98, with g their gravity (with
# Slow Falling the game doesn't count the fall: if they have it now, it came after landing). If it's the descent of
# their previous bounce (#chain 1), it starts where that bounce stops rising; otherwise from rest. They hit with the u
# of the move that touches the ground: the last one starting before #h (with one centimeter of slack: the stat is in
# centimeters, and may not count the last move, the one landing halfway). Slime reverses it (here, x #power %) and in
# that same tick gravity and air drag already act on it
execute store result score #g daisukes.slimey run attribute @s minecraft:gravity get 100000
scoreboard players set #V daisukes.slimey 0
scoreboard players set #vy daisukes.slimey 0
execute if score #g daisukes.slimey matches ..0 run return 0
# Beyond 400 blocks nothing changes: it's already falling at full speed
execute if score #h daisukes.slimey matches 40001.. run scoreboard players set #h daisukes.slimey 40000
scoreboard players operation #lim daisukes.slimey = #h daisukes.slimey
scoreboard players operation #lim daisukes.slimey *= #1000 daisukes.slimey
scoreboard players add #lim daisukes.slimey 1000
scoreboard players set #u daisukes.slimey 0
execute if score #chain daisukes.slimey matches 1 run function daisukes:modifiers/slimey/math/apex
scoreboard players set #s daisukes.slimey 0
scoreboard players set #i daisukes.slimey 0
function daisukes:modifiers/slimey/math/impact_step
scoreboard players operation #V daisukes.slimey = #u daisukes.slimey
scoreboard players operation #V daisukes.slimey *= #power daisukes.slimey
scoreboard players operation #V daisukes.slimey /= #100 daisukes.slimey
scoreboard players operation #V daisukes.slimey -= #g daisukes.slimey
scoreboard players operation #V daisukes.slimey *= #98 daisukes.slimey
scoreboard players operation #V daisukes.slimey /= #100 daisukes.slimey
scoreboard players operation #vy daisukes.slimey = #V daisukes.slimey
scoreboard players operation #vy daisukes.slimey /= #10 daisukes.slimey
