# A stepped block (at its bottom corner): counts and, with #do 1, a marker (only one per block)
scoreboard players add #cols daisukes.weight 1
execute if score #do daisukes.weight matches 1 unless entity @e[type=minecraft:marker,tag=daisukes.weight_col,distance=..0.01] run summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.weight", "daisukes.weight_col"]}
