# As an appearing mob, where it is: no longer invisible until Spooky ends, in a burst of black smoke
effect clear @s minecraft:invisibility
tag @s remove daisukes.sp_hid
tag @s add daisukes.sp_seen
particle minecraft:squid_ink ~ ~0.7 ~ 0.3 0.5 0.3 0.05 20
