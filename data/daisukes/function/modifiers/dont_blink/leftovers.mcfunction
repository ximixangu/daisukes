# Every second (core/leftovers), only while Don't Blink is not active: whatever was in unloaded chunks
execute if data storage daisukes:state {active: ["dont_blink"]} run return 0
execute as @e[type=minecraft:creaking,tag=daisukes.heart_creaking] at @s run function daisukes:modifiers/dont_blink/vanish
kill @e[type=minecraft:interaction,tag=daisukes.heart_hit]
tag @a[tag=daisukes.heart_bound] remove daisukes.heart_bound
