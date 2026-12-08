# As a blue box: when the countdown ends, the swap (swap/start)
function daisukes:modifiers/world_edit/box/tick
execute if score @s daisukes.we_t matches ..0 run function daisukes:modifiers/world_edit/swap/start
