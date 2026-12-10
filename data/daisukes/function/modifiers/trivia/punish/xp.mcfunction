# All their experience goes: every level and the bar. Without any: weakness instead
execute store result score #n daisukes.trivia run xp query @s levels
execute store result score #s daisukes.trivia run xp query @s points
execute if score #n daisukes.trivia matches 0 if score #s daisukes.trivia matches 0 run return run function daisukes:modifiers/trivia/punish/weakness
xp set @s 0 levels
xp set @s 0 points
playsound minecraft:entity.experience_orb.pickup player @a ~ ~ ~ 1 0.5
