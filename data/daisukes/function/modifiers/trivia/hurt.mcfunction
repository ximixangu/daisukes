# Macro {n, type}: as a player, n damage of the given type, but at most their health minus 1: it never kills
execute store result score #h daisukes.trivia run data get entity @s Health
scoreboard players remove #h daisukes.trivia 1
$scoreboard players set #n daisukes.trivia $(n)
execute if score #n daisukes.trivia > #h daisukes.trivia run scoreboard players operation #n daisukes.trivia = #h daisukes.trivia
execute if score #n daisukes.trivia matches ..0 run return 0
execute store result storage daisukes:trivia h.n int 1 run scoreboard players get #n daisukes.trivia
$data modify storage daisukes:trivia h.type set value "$(type)"
function daisukes:modifiers/trivia/hurt_do with storage daisukes:trivia h
