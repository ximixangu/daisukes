# As a wave zombified piglin (Nether) that just came out, where it is: it joins the horde and comes already angry at
# the wave's player (tag daisukes.zt_me) until #anger_end. As always, when it sees them it will call the ones around.
# It comes out facing them, in a puff of smoke, and adults run a bit faster (traits_piglin)
tag @s add daisukes.zt
scoreboard players operation @s daisukes.zt_g = #grace daisukes.zt
rotate @s facing entity @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] eyes
data modify entity @s angry_at set from entity @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] UUID
execute store result entity @s anger_end_time long 1 run scoreboard players get #anger_end daisukes.zt
function daisukes:modifiers/zombie_tsunami/horde/traits_piglin with storage daisukes:zombie_tsunami cfg
particle minecraft:poof ~ ~0.9 ~ 0.35 0.6 0.35 0.02 16
