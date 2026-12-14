# As the mount of the rider that just came out, where it is: part of the horde (zt_mount; it doesn't run faster, the
# rider steers it) and new (zt_new, until done). It comes out facing the wave's player, in a puff of smoke. If it
# already comes out with a rider (like the ones that spawn at night), that rider is the horde's (horde/join)
tag @s add daisukes.zt_mount
tag @s add daisukes.zt_new
rotate @s facing entity @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] eyes
execute on passengers run function daisukes:modifiers/zombie_tsunami/horde/join
particle minecraft:poof ~ ~1.2 ~ 0.6 0.8 0.6 0.02 24
