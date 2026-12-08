# As a hitbox (every second): if its creaking is gone, removed
scoreboard players operation #o daisukes.heart = @s daisukes.heart
execute as @e[type=minecraft:creaking,tag=daisukes.heart_creaking] if score @s daisukes.heart = #o daisukes.heart run return 0
function daisukes:modifiers/heartbound/remove
