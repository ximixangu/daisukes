# Every second (core/leftovers), only while Ctrl+Z is not active (and black blocks aren't disappearing):
# whatever was in unloaded chunks, players who were away and the vault
execute if data storage daisukes:state {active: ["ctrl_z"]} run return 0
execute if data storage daisukes:earth {fading: 1b} run return 0
execute as @e[type=minecraft:block_display,tag=daisukes.earth_black] at @s run function daisukes:modifiers/ctrl_z/fade_one
kill @e[tag=daisukes.earth,type=!minecraft:player]
execute as @a[tag=daisukes.earth_tough] run function daisukes:modifiers/ctrl_z/tough_off
advancement revoke @a[tag=daisukes.earth_placing] only daisukes:ctrl_z/where
tag @a remove daisukes.earth_placing
tag @a remove daisukes.earth_many
execute if data storage daisukes:earth {vault: 1b} in minecraft:overworld run forceload remove 29999008 29999008
data remove storage daisukes:earth vault
