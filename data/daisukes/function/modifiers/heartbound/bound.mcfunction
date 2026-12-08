# As a bound player (every second): is their creaking there? (if not, another one comes out behind them)
scoreboard players set #near daisukes.heart 0
execute as @e[type=minecraft:creaking,tag=daisukes.heart_creaking] if score @s daisukes.heart = #me daisukes.heart run function daisukes:modifiers/heartbound/creak_check
execute if score #near daisukes.heart matches 0 run function daisukes:modifiers/heartbound/haunt
