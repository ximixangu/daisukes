# Mentre en quedin per treure (#k) i n'hi hagi a la llista: una a l'atzar (r.i) surt i es treu de la llista
execute if score #k daisukes.item_drop matches ..0 run return 0
execute unless data storage daisukes:item_drop inv[0] run return 0
execute store result score #n daisukes.item_drop run data get storage daisukes:item_drop inv
execute store result storage daisukes:item_drop r.max int 1 run scoreboard players remove #n daisukes.item_drop 1
data modify storage daisukes:item_drop r.i set value 0
execute if score #n daisukes.item_drop matches 1.. run function daisukes:modifiers/item_drop/scatter/roll with storage daisukes:item_drop r
function daisukes:modifiers/item_drop/scatter/take with storage daisukes:item_drop r
scoreboard players remove #k daisukes.item_drop 1
function daisukes:modifiers/item_drop/scatter/pick
