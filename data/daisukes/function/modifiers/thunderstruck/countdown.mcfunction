# As the marker and at its position
scoreboard players add @s daisukes.thunder_t 1

# Danger zone: the bolt hits up to ~3 blocks around
particle minecraft:dust{color:[1.0,0.85,0.1],scale:1.2} ~ ~0.1 ~ 1.5 0 1.5 0 3 force
particle minecraft:electric_spark ~ ~0.1 ~ 0.3 0 0.3 0.05 1 force

# 40 ticks (2 s) of warning before the bolt
execute if score @s daisukes.thunder_t matches 40.. run function daisukes:modifiers/thunderstruck/strike
