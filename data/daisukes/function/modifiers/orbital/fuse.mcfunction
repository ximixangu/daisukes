# This tick's values for the skins: age, what's left and the outline color
scoreboard players operation #age daisukes.orb = @s daisukes.orb_age
scoreboard players operation #left daisukes.orb = @s daisukes.orb_life
scoreboard players operation #left daisukes.orb -= #age daisukes.orb
# White while a perfect is possible (1.2 s), then the kind's color, blinking red in the last second and a half, and
# white when it inflates to explode
scoreboard players operation #glow daisukes.orb = @s daisukes.orb_color
execute if score #age daisukes.orb matches ..24 run scoreboard players set #glow daisukes.orb 16777215
scoreboard players operation #m daisukes.orb = #age daisukes.orb
scoreboard players operation #m daisukes.orb %= #6 daisukes.orb
scoreboard players set #flash daisukes.orb 0
execute if score #left daisukes.orb matches ..30 if score #m daisukes.orb matches ..2 run scoreboard players set #flash daisukes.orb 1
execute if score #flash daisukes.orb matches 1 run scoreboard players set #glow daisukes.orb 16723504
execute if score #left daisukes.orb matches ..3 run scoreboard players set #glow daisukes.orb 16777215

# Warning: five beeps, higher each time. They play from the orb, so they help find it
execute if score #left daisukes.orb matches 30 at @s run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 0.8 1
execute if score #left daisukes.orb matches 24 at @s run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 0.8 1.19
execute if score #left daisukes.orb matches 18 at @s run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 0.8 1.41
execute if score #left daisukes.orb matches 12 at @s run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 0.8 1.68
execute if score #left daisukes.orb matches 6 at @s run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 0.8 2

execute at @s positioned ~ ~0.4 ~ run function daisukes:modifiers/orbital/trail
execute if entity @s[tag=daisukes.orb_copper] run function daisukes:modifiers/orbital/copper/rust
