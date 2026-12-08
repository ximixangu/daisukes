# As each living player, at their feet and looking where they look
execute unless score @s daisukes.le_id matches 1.. store result score @s daisukes.le_id run scoreboard players add #ids daisukes.le 1
scoreboard players operation #me daisukes.le = @s daisukes.le_id

# In bed they don't shoot (otherwise they'd burn the ceiling while asleep): no lasers and no heating
execute if block ~ ~ ~ #minecraft:beds run return run scoreboard players set @s daisukes.le_heat 0

# The beam doesn't hit them or what they ride (the horse in front of their eyes)
tag @s add daisukes.le_me
execute on vehicle run tag @s add daisukes.le_me
scoreboard players operation #tgt daisukes.le = @s daisukes.le_tgt
scoreboard players operation #heat daisukes.le = @s daisukes.le_heat
function daisukes:modifiers/laser_eyes/ray/start
scoreboard players operation @s daisukes.le_tgt = #tgt daisukes.le
scoreboard players operation @s daisukes.le_heat = #heat daisukes.le
function daisukes:modifiers/laser_eyes/beam/update
execute on vehicle run tag @s remove daisukes.le_me
tag @s remove daisukes.le_me
