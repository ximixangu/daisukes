# First time we see them: a number, and the creaking at 8 s (with more players, 2 s after the previous one)
tag @s remove daisukes.heart_bound
scoreboard players add #next daisukes.heart 1
scoreboard players operation @s daisukes.heart = #next daisukes.heart
scoreboard players operation @s daisukes.heart_t = #next daisukes.heart
scoreboard players operation @s daisukes.heart_t *= #40 daisukes.heart
scoreboard players add @s daisukes.heart_t 120
scoreboard players operation @s daisukes.heart_l = #now daisukes.heart
