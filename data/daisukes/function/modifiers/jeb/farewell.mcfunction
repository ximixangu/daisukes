# As a jeb_ sheep when the modifier ends: dies without leaving TNT, wool or meat (no slimes from Slimey's Oozing either)
data modify entity @s DeathLootTable set value "minecraft:empty"
effect clear @s minecraft:oozing
kill @s
