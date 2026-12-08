# As the player, at their feet: level by winding (0: 75 % or more ... 3: below 25 %, 4: zero)
scoreboard players set #ti daisukes.cw 0
execute if score @s daisukes.cw_s matches ..17999 run scoreboard players set #ti daisukes.cw 1
execute if score @s daisukes.cw_s matches ..11999 run scoreboard players set #ti daisukes.cw 2
execute if score @s daisukes.cw_s matches ..5999 run scoreboard players set #ti daisukes.cw 3
execute if score @s daisukes.cw_s matches ..0 run scoreboard players set #ti daisukes.cw 4
execute unless score @s daisukes.cw_t = #ti daisukes.cw run function daisukes:modifiers/clockwork/relevel
# Look of the key and the bar: 0 full (free), 1 normal, 2 low (level 3 or 4)
scoreboard players set #lk daisukes.cw 1
execute if score @s daisukes.cw_h matches 1.. run scoreboard players set #lk daisukes.cw 0
execute if score #ti daisukes.cw matches 3.. run scoreboard players set #lk daisukes.cw 2
execute unless score @s daisukes.cw_v = #lk daisukes.cw run function daisukes:modifiers/clockwork/relook
# Locked up: the spring creaks (#frozen damage every #frozen_t ticks) and glows, so friends can find them
execute if score #ti daisukes.cw matches 4 run function daisukes:modifiers/clockwork/frozen
# The top bar: the winding they have left
scoreboard players operation #pct daisukes.cw = @s daisukes.cw_s
scoreboard players operation #pct daisukes.cw /= #240 daisukes.cw
execute store result storage daisukes:clockwork n int 1 run scoreboard players get @s daisukes.cw
function daisukes:modifiers/clockwork/bar/show with storage daisukes:clockwork
