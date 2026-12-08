# As a player, at their feet. Near any jeb_: counter to zero (it used to be shared by all players and never reset)
execute if entity @e[type=minecraft:sheep,tag=daisukes.jeb_sheep,distance=..9] run return run scoreboard players set @s daisukes.jeb 0

scoreboard players add @s daisukes.jeb 1
execute if score @s daisukes.jeb matches 20.. run function daisukes:modifiers/jeb/punish
