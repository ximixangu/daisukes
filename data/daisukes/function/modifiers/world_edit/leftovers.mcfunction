# Every second (core/leftovers) while World Edit is not active: boxes that were in unloaded chunks and the vault
execute if data storage daisukes:state {active: ["world_edit"]} run return 0
kill @e[type=!minecraft:player,tag=daisukes.we]
execute if data storage daisukes:world_edit {vault: 1b} in minecraft:overworld run forceload remove 29998976 29998976 29999007 29999007
data remove storage daisukes:world_edit vault
