# First time we see them during this modifier
execute unless score @s daisukes.shift_uid = @s daisukes.shift_uid run function daisukes:modifiers/hotbar_shift/first
# A screen is open (chest, villager...): the illusion waits until they move their view again
execute if score @s daisukes.shift_rot = @s daisukes.shift_rot run return run function daisukes:modifiers/hotbar_shift/paused
function daisukes:modifiers/hotbar_shift/sync
