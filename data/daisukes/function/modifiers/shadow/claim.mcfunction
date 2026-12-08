# As a shadow, from its player's position
scoreboard players set #found daisukes.shadow 1
tag @s add daisukes.shadow_claimed

# Dances in a circle around the player, 4 blocks away and facing them (unless waiting to strike)
execute if entity @s[tag=!daisukes.shadow_armed] rotated as @s rotated ~182 0 run tp @s ^ ^ ^4 facing ~ ~1.5 ~
