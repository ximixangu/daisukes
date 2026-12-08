# Every second while Shadow Beat is not active: shadows left in unloaded chunks
# (e.g. the world closed with the modifier active and on reopening it's deactivated before they load)
execute if data storage daisukes:state {active: ["shadow"]} run return 0
execute as @e[type=minecraft:mannequin,tag=daisukes.shadow] at @s run function daisukes:modifiers/shadow/vanish
