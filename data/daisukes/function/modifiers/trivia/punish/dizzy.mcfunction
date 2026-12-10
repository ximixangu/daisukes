# Dizzy: their view jerks around for 8 s (dizzy_tick), and they feel sick for 15 s. Again while it lasts: 8 s more
effect give @s minecraft:nausea 15 0
scoreboard players set @s daisukes.trivia_dizzy 160
tag @s add daisukes.trivia_linger
playsound minecraft:entity.illusioner.mirror_move player @a ~ ~ ~ 1 0.6
