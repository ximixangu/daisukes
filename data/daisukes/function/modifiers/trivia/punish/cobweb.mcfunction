# Teranyines als peus i al cap (nomes on hi ha aire), 6 s (web_on). Si no hi ha lloc per a cap, lentitud
playsound minecraft:block.cobweb.place block @a ~ ~ ~ 1 1
execute if block ~ ~ ~ #minecraft:air align xyz run summon minecraft:marker ~0.5 ~0.5 ~0.5 {Tags: ["daisukes.trivia_web", "daisukes.trivia_new"]}
execute if block ~ ~1 ~ #minecraft:air align xyz run summon minecraft:marker ~0.5 ~1.5 ~0.5 {Tags: ["daisukes.trivia_web", "daisukes.trivia_new"]}
execute unless entity @e[type=minecraft:marker,tag=daisukes.trivia_new] run effect give @s minecraft:slowness 6 3
execute as @e[type=minecraft:marker,tag=daisukes.trivia_new] at @s run function daisukes:modifiers/trivia/punish/web_on
