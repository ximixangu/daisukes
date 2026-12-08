# Appears: a column of sparks, a ring of embers and a "ding" for everyone nearby
particle minecraft:end_rod ~ ~0.2 ~ 0.05 0.5 0.05 0.02 8 force @a[distance=..24]
particle minecraft:electric_spark ~ ~0.3 ~ 0.35 0.05 0.35 0.08 14 force @a[distance=..24]
particle minecraft:dust{color:[1.0,0.3,0.05],scale:1.8} ~ ~0.1 ~ 0.4 0 0.4 0 10 force @a[distance=..24]
playsound minecraft:block.note_block.pling block @a[distance=..16] ~ ~ ~ 0.7 1.5
playsound minecraft:block.amethyst_block.chime block @a[distance=..16] ~ ~ ~ 1 1.2
