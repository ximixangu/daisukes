# As the freed player (alive): a totem shower, a chord of bells and 2 golden hearts for 30 s
particle minecraft:totem_of_undying ~ ~1 ~ 0.5 0.8 0.5 0.35 50 force @a[distance=..48]
playsound minecraft:block.note_block.bell player @a ~ ~ ~ 1 1
playsound minecraft:block.note_block.bell player @a ~ ~ ~ 1 1.259921
playsound minecraft:block.note_block.bell player @a ~ ~ ~ 1 1.498307
playsound minecraft:block.amethyst_block.resonate player @a ~ ~ ~ 1 1.2
effect give @s minecraft:absorption 30 0 true
