# Like the potion's cloud. Water only takes air or plants (never a chest, a bed, a slab...): if there's a block where
# it landed, it goes to the one above
execute unless dimension minecraft:the_nether if block ~ ~ ~ #minecraft:replaceable run setblock ~ ~ ~ minecraft:water
execute unless dimension minecraft:the_nether unless block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run setblock ~ ~1 ~ minecraft:water
execute if dimension minecraft:the_nether if block ~ ~ ~ #minecraft:replaceable run setblock ~ ~ ~ minecraft:lava
execute if dimension minecraft:the_nether unless block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run setblock ~ ~1 ~ minecraft:lava
kill @s
