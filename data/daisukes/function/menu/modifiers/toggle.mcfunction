# Click on a modifier of the list (1000 + its index in the registry): switches it on or off and its page comes back.
# Everyone is told when this player goes back to the main menu (menu/back), not on every click
scoreboard players operation #index daisukes.math = #menu daisukes.math
scoreboard players remove #index daisukes.math 1000
data remove storage daisukes:menu args
execute store result storage daisukes:menu args.index int 1 run scoreboard players get #index daisukes.math
function daisukes:menu/modifiers/toggle_find with storage daisukes:menu args
execute if data storage daisukes:menu args.id run function daisukes:menu/modifiers/toggle_apply with storage daisukes:menu args
execute if data storage daisukes:menu args.id run tag @s add daisukes.mods_changed

scoreboard players operation #page daisukes.math = #index daisukes.math
scoreboard players operation #page daisukes.math /= #page_size daisukes.math
scoreboard players add #page daisukes.math 1
function daisukes:menu/modifiers/show
