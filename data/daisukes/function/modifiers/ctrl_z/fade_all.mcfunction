# All at once (if Ctrl+Z comes up again before they finish disappearing)
execute as @e[type=minecraft:block_display,tag=daisukes.earth_black] at @s run function daisukes:modifiers/ctrl_z/fade_one
schedule clear daisukes:modifiers/ctrl_z/fade
function daisukes:modifiers/ctrl_z/fade_end
