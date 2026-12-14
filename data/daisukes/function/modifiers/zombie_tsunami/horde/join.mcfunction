# As a wave zombie that just came out (or the rider that already had a mount), where it is: it joins the horde, with
# #grace seconds to find the player on its own (second). It comes out facing the wave's player (tag daisukes.zt_me),
# in a puff of smoke like a spawner's, and with what horde members have (traits)
tag @s add daisukes.zt
scoreboard players operation @s daisukes.zt_g = #grace daisukes.zt
rotate @s facing entity @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] eyes
function daisukes:modifiers/zombie_tsunami/horde/traits with storage daisukes:zombie_tsunami cfg
particle minecraft:poof ~ ~0.9 ~ 0.35 0.6 0.35 0.02 16
