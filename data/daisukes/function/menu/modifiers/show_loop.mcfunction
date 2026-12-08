# One modifier of the registry (menu/modifiers/show): #i is its index and 1000 + #i the code of its button
data modify storage daisukes:menu entry.id set from storage daisukes:menu queue[0]
scoreboard players operation #code daisukes.math = #i daisukes.math
scoreboard players add #code daisukes.math 1000
execute store result storage daisukes:menu entry.code int 1 run scoreboard players get #code daisukes.math
function daisukes:menu/modifiers/entry with storage daisukes:menu entry

data remove storage daisukes:menu queue[0]
scoreboard players add #i daisukes.math 1
execute if data storage daisukes:menu queue[0] run function daisukes:menu/modifiers/show_loop
