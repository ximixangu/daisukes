# As the mob at the other end of the beam: tag oc_b and the pointer at its center
tag @s add daisukes.oc_b
execute at @s rotated 0 0 positioned ^ ^ ^10 facing entity @s eyes positioned as @s positioned ^ ^ ^2.95 rotated ~180 ~ positioned ^ ^ ^2.95 run tp @e[type=minecraft:marker,tag=daisukes.oc_pointer,limit=1] ~ ~ ~
