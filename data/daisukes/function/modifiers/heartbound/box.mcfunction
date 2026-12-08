# As the creaking's hitbox (at the creaking): moves there. If someone hit it (attack), it counts
tp @s ~ ~ ~
scoreboard players add #box daisukes.heart 1
execute if data entity @s attack run function daisukes:modifiers/heartbound/box_hit
