# Enable all (201-299, from that page of the list, which comes back). The pool refills with all of them at the next roll
data remove storage daisukes:settings disabled
data remove storage daisukes:temp pool
tag @s add daisukes.mods_changed
scoreboard players operation #page daisukes.math = #menu daisukes.math
scoreboard players remove #page daisukes.math 200
function daisukes:menu/modifiers/show
