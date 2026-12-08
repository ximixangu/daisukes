# Noise this tick: walking 1 per 10 cm, sprinting 2, jumping 50, hitting 40. Sneaking makes none
scoreboard players operation #n daisukes.hush = @s daisukes.hush_sprint
scoreboard players operation #n daisukes.hush *= #2 daisukes.hush
scoreboard players operation #n daisukes.hush += @s daisukes.hush_walk
scoreboard players operation #n daisukes.hush /= #10 daisukes.hush
execute if score @s daisukes.hush_jump matches 1.. run scoreboard players add #n daisukes.hush 80
execute if score @s daisukes.hush_hit matches 1.. run scoreboard players add #n daisukes.hush 80

execute if score #phase daisukes.hush matches 0 if score #deaf daisukes.hush matches ..0 run scoreboard players operation #noise daisukes.hush += #n daisukes.hush

# Silence: move more than a block, jump or hit and you're caught (once per silence)
execute if score #phase daisukes.hush matches 2 run scoreboard players operation @s daisukes.hush_still += #n daisukes.hush
execute if score #phase daisukes.hush matches 2 if score @s daisukes.hush_still matches 10.. unless entity @s[tag=daisukes.hush_caught] run function daisukes:modifiers/hush/caught

scoreboard players operation @s daisukes.hush += #n daisukes.hush
execute if score #ring daisukes.hush matches 0 run function daisukes:modifiers/hush/ring
