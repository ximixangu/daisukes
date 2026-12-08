# As a crown: breaks into gold dust
particle minecraft:item{item: "minecraft:gold_nugget"} ~ ~0.5 ~ 0.15 0.15 0.15 0.08 10
particle minecraft:wax_on ~ ~0.5 ~ 0.2 0.2 0.2 0 8
playsound minecraft:block.amethyst_block.break master @a[distance=..24] ~ ~ ~ 0.8 1.4
kill @s
