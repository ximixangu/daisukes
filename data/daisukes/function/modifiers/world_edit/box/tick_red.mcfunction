# As a red box: if the countdown ends and it's still there, the blue one didn't find it (it was in an unloaded chunk):
# it fades without swapping anything
function daisukes:modifiers/world_edit/box/tick
execute if score @s daisukes.we_t matches ..0 run function daisukes:modifiers/world_edit/box/fizzle
