# It's the placed block if nothing is below, it doesn't hang and it's the type in hand (main or offhand)
execute unless block ~ ~-1 ~ #minecraft:replaceable run return 0
execute if function daisukes:modifiers/heavy_blocks/exempt run return 0
scoreboard players set #ok daisukes.heavy 0
execute store success score #ok daisukes.heavy run function daisukes:modifiers/heavy_blocks/drop with storage daisukes:heavy main
execute if score #ok daisukes.heavy matches 0 store success score #ok daisukes.heavy run function daisukes:modifiers/heavy_blocks/drop with storage daisukes:heavy off
return run scoreboard players get #ok daisukes.heavy
