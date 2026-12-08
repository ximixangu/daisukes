# As a watched mob. HurtTime is set to 10 on damage and drops 1 every tick: if it's higher than at the last check (8
# ticks ago), it took damage (#hurt 1). Player hits already set it to 10 (hit/mark): they aren't counted again
execute store result score #ht daisukes.em run data get entity @s HurtTime
execute if score #ht daisukes.em > @s daisukes.em_ht run scoreboard players set #hurt daisukes.em 1
scoreboard players operation @s daisukes.em_ht = #ht daisukes.em
