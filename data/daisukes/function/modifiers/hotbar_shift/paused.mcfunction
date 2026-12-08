# A screen is open: when they move their view again (screen closed), the illusion returns
function daisukes:modifiers/hotbar_shift/rot
execute if score #rot daisukes.shift = @s daisukes.shift_rot run return 0
scoreboard players reset @s daisukes.shift_rot
function daisukes:modifiers/hotbar_shift/sync
