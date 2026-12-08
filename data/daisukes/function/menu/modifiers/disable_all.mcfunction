# Disable all (301-399, from that page of the list, which comes back), to then enable only the wanted ones.
# With none enabled the challenge can't start
data modify storage daisukes:temp all_queue set from storage daisukes:registry modifiers
execute if data storage daisukes:temp all_queue[0] run function daisukes:menu/modifiers/disable_all_loop
data remove storage daisukes:temp pool
tag @s add daisukes.mods_changed
scoreboard players operation #page daisukes.math = #menu daisukes.math
scoreboard players remove #page daisukes.math 300
function daisukes:menu/modifiers/show
