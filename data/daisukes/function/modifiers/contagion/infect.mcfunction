# As a mob near a player: glows green (the team color) while it stays close
execute if entity @s[tag=!daisukes.jeb_sheep] run effect give @s minecraft:glowing 1 0 true
execute if entity @s[team=,tag=!daisukes.jeb_sheep] run team join daisukes.contagion
