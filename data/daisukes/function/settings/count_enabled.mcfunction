# How many modifiers can come up (#enabled) out of all registered ones (#total): the ones not disabled in the menu
# (daisukes:settings disabled). Used by start, menu/start and menu/modifiers/announce
scoreboard players set #enabled daisukes.math 0
execute store result score #total daisukes.math run data get storage daisukes:registry modifiers
data modify storage daisukes:temp count_queue set from storage daisukes:registry modifiers
execute if data storage daisukes:temp count_queue[0] run function daisukes:settings/count_enabled_loop
