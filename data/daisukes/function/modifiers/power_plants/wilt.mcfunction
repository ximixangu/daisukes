# As a garden creeper, where it is (the modifier is over, or it was from a previous activation): it wilts and dies,
# without dropping gunpowder (nor slimes from Slimey's Oozing). /kill: not even The King's court prevents it
particle minecraft:block{block_state: "minecraft:dead_bush"} ~ ~0.5 ~ 0.3 0.4 0.3 0 15
particle minecraft:poof ~ ~0.5 ~ 0.2 0.3 0.2 0.02 6
playsound minecraft:block.azalea_leaves.break hostile @a ~ ~ ~ 1 0.6
data merge entity @s {DeathLootTable: "minecraft:empty"}
effect clear @s minecraft:oozing
kill @s
