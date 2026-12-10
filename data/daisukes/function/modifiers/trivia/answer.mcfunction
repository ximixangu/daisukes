# As a player who pressed a button (1-4: A, B, C, D) or ran /trigger. Without a question pending it doesn't count;
# neither does a number that isn't a button, and they can answer again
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
function daisukes:modifiers/trivia/fail
