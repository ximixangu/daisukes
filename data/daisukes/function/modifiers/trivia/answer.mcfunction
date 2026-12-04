# Com al jugador que ha premut un boto (1-4: A, B, C, D) o ha fet /trigger. Sense pregunta pendent no compta; un numero
# que no es cap boto tampoc, i pot tornar a contestar
scoreboard players operation #k daisukes.trivia = @s daisukes.trivia_a
scoreboard players set @s daisukes.trivia_a 0
execute unless entity @s[tag=daisukes.trivia_ask] run return 0
execute unless score #k daisukes.trivia matches 1..4 run return run scoreboard players enable @s daisukes.trivia_a
execute store result storage daisukes:trivia m.k int 1 run scoreboard players remove #k daisukes.trivia 1
execute store result storage daisukes:trivia m.q int 1 run scoreboard players get @s daisukes.trivia_q
execute store result storage daisukes:trivia m.r int 1 run scoreboard players get @s daisukes.trivia_r
function daisukes:modifiers/trivia/pick with storage daisukes:trivia m
execute if score #o daisukes.trivia matches 0 run return run function daisukes:modifiers/trivia/right
playsound minecraft:entity.villager.no master @s ~ ~ ~ 0.8 1
data modify storage daisukes:trivia m.head set value "✘ Wrong!"
function daisukes:modifiers/trivia/fail
