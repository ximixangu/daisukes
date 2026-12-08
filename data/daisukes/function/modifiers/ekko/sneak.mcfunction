# As a player who just pressed Shift
tag @s add daisukes.ek_held
# They already have an echo waiting, or can't leave one yet (#cooldown)
execute if score @s daisukes.ek_t matches 1.. run return 0
execute if score @s daisukes.ek_cd matches 1.. run return 0
function daisukes:modifiers/ekko/echo/make
