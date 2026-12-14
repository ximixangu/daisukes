# As a creaking: it goes without a trace, below the world (no drops, nor slimes from Slimey's Oozing)
execute if score @s daisukes.heart matches 1.. run function daisukes:modifiers/dont_blink/unbox
scoreboard players reset @s
effect clear @s minecraft:oozing
tp @s ~ -400 ~
kill @s
