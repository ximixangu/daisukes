# As a horde zombie (or mount), where it is: the tsunami is over and it withers away (no slimes from Slimey's Oozing).
# Not a zombie villager being cured (ConversionTime): it leaves the horde and finishes curing, as always
execute if entity @s[type=minecraft:zombie_villager,nbt=!{ConversionTime: -1}] run return run tag @s remove daisukes.zt
particle minecraft:large_smoke ~ ~0.8 ~ 0.3 0.5 0.3 0.02 8
effect clear @s minecraft:oozing
kill @s
