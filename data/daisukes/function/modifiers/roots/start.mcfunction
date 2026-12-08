# As each player when the roots come out (all at once), at the 4 corners of their block. No warning: if they were
# already moving (walking or sprinting, even slowly), they dodge them. If still or sneaking, they're grabbed at once
scoreboard players operation #me daisukes.roots = @s daisukes.roots
execute if score @s daisukes.roots_q matches 10.. run return run function daisukes:modifiers/roots/dodge
scoreboard players set @s daisukes.roots_p 1
execute align xz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.roots", "daisukes.roots_center", "daisukes.roots_new"]}
scoreboard players operation @e[tag=daisukes.roots_new] daisukes.roots = #me daisukes.roots
tag @e[tag=daisukes.roots_new] remove daisukes.roots_new
execute align xz run function daisukes:modifiers/roots/tufts
execute align xz positioned ~0.5 ~ ~0.5 run playsound minecraft:block.rooted_dirt.break player @a ~ ~ ~ 0.8 0.6
execute align xz positioned ~0.5 ~ ~0.5 run playsound minecraft:block.hanging_roots.place player @a ~ ~ ~ 0.7 0.8
