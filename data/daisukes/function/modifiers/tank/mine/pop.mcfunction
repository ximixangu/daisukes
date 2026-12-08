# As a mine without ground, where it is: it breaks
particle minecraft:block{block_state: "minecraft:yellow_concrete"} ~ ~0.2 ~ 0.15 0.15 0.15 0 12
playsound minecraft:block.metal.break block @a ~ ~ ~ 0.8 1.4
kill @s
