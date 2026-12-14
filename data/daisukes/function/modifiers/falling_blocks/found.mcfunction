# It's the placed block if nothing is below, it doesn't hang and it's the type in hand (main or offhand)
execute unless block ~ ~-1 ~ #minecraft:replaceable run return 0
execute if function daisukes:modifiers/falling_blocks/exempt run return 0
scoreboard players set #ok daisukes.falling 0
execute store success score #ok daisukes.falling run function daisukes:modifiers/falling_blocks/drop with storage daisukes:falling main
execute if score #ok daisukes.falling matches 0 store success score #ok daisukes.falling run function daisukes:modifiers/falling_blocks/drop with storage daisukes:falling off
return run scoreboard players get #ok daisukes.falling
