# As an heir, every second. If no crown is flying to its head anymore (it faded, went to another...), it stops being
# the heir
execute unless score @s daisukes.king_id matches 1.. run return run function daisukes:modifiers/king/ruler/unheir
scoreboard players operation #cid daisukes.king_id = @s daisukes.king_id
execute as @e[type=minecraft:text_display,tag=daisukes.king_fly,tag=!daisukes.king_to_wearer] if score @s daisukes.king_id = #cid daisukes.king_id run return 0
function daisukes:modifiers/king/ruler/unheir
