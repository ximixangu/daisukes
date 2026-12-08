# As a player out of water, at their feet
scoreboard players set @s daisukes.heat_w 0

# Already burning: keeps burning until they touch water
execute if score @s daisukes.heat_b matches 1.. run return run function daisukes:modifiers/overheat/burn

# Heats up. At the top, starts burning
scoreboard players add @s daisukes.heat 1
execute if score @s daisukes.heat >= #max daisukes.heat run return run function daisukes:modifiers/overheat/ignite

# Warnings, closer and closer: from half, sweating; from 80 %, also smoke and crackles.
# Right at 80 %, a soft fire crackle only they hear
execute if score @s daisukes.heat = #hot daisukes.heat run playsound minecraft:block.fire.ambient player @s ~ ~ ~ 0.5 1.3
execute if score @s daisukes.heat >= #hot daisukes.heat run return run function daisukes:modifiers/overheat/fx/hot
execute if score @s daisukes.heat >= #warm daisukes.heat run function daisukes:modifiers/overheat/fx/warm
