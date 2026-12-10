# Four bees, angry at them for 60 s
summon minecraft:bee ~ ~1 ~ {Tags: ["daisukes.trivia_new"]}
summon minecraft:bee ~ ~1 ~ {Tags: ["daisukes.trivia_new"]}
summon minecraft:bee ~ ~1 ~ {Tags: ["daisukes.trivia_new"]}
summon minecraft:bee ~ ~1 ~ {Tags: ["daisukes.trivia_new"]}
data modify storage daisukes:trivia h.u set from entity @s UUID
execute store result score #gt daisukes.trivia run time query gametime
scoreboard players add #gt daisukes.trivia 1200
execute as @e[type=minecraft:bee,tag=daisukes.trivia_new] run data modify entity @s angry_at set from storage daisukes:trivia h.u
execute as @e[type=minecraft:bee,tag=daisukes.trivia_new] store result entity @s anger_end_time long 1 run scoreboard players get #gt daisukes.trivia
tag @e[type=minecraft:bee,tag=daisukes.trivia_new] remove daisukes.trivia_new
playsound minecraft:entity.bee.loop_aggressive hostile @a ~ ~ ~ 1 1
