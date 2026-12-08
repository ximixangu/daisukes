# As a living player who had died. If no jeb_ is nearby, they get a new one (jeb/adopt)
scoreboard players set @s daisukes.jeb_deaths 0
execute at @s unless entity @e[type=minecraft:sheep,tag=daisukes.jeb_sheep,distance=..8] run scoreboard players reset @s daisukes.jeb
