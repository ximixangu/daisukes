# Cames de gelatina: no pot saltar, 15 s (jelly_off)
function daisukes:modifiers/trivia/linger_end
attribute @s minecraft:jump_strength modifier add daisukes:trivia_jelly -1 add_multiplied_total
tag @s add daisukes.trivia_jelly
scoreboard players set @s daisukes.trivia_e 300
playsound minecraft:entity.slime.squish_small player @a ~ ~ ~ 1 0.6
