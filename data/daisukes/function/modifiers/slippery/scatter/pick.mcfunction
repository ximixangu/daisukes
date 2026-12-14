# While some are left to drop (#k) and the list isn't empty: a random one (r.i) drops and leaves the list
execute if score #k daisukes.slippery matches ..0 run return 0
execute unless data storage daisukes:slippery inv[0] run return 0
execute store result score #n daisukes.slippery run data get storage daisukes:slippery inv
execute store result storage daisukes:slippery r.max int 1 run scoreboard players remove #n daisukes.slippery 1
data modify storage daisukes:slippery r.i set value 0
execute if score #n daisukes.slippery matches 1.. run function daisukes:modifiers/slippery/scatter/roll with storage daisukes:slippery r
function daisukes:modifiers/slippery/scatter/take with storage daisukes:slippery r
scoreboard players remove #k daisukes.slippery 1
function daisukes:modifiers/slippery/scatter/pick
