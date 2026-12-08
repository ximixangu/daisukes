# As a player who died or rejoined: nothing half done (attribute modifiers are saved on the player). Whoever rejoins
# checks again whether Jump King can work (maybe the world has been reopened by now)
execute if score @s daisukes.jk_left matches 1.. run tag @s remove daisukes.jk_ok
execute if score @s daisukes.jk_left matches 1.. run tag @s remove daisukes.jk_off
scoreboard players set @s daisukes.jk_dead 0
scoreboard players set @s daisukes.jk_left 0
function daisukes:modifiers/jump_king/reset
