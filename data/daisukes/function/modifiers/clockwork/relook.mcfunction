# As a player changing look (#lk): the key (glows when full, dark when low) and the bar
scoreboard players operation @s daisukes.cw_v = #lk daisukes.cw
scoreboard players operation #tg daisukes.cw = @s daisukes.cw
execute as @e[type=minecraft:item_display,tag=daisukes.cw_key] if score @s daisukes.cw = #tg daisukes.cw run function daisukes:modifiers/clockwork/key_item
execute store result storage daisukes:clockwork n int 1 run scoreboard players get @s daisukes.cw
function daisukes:modifiers/clockwork/bar/look with storage daisukes:clockwork
