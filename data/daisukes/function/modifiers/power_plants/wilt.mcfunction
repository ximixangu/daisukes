# Com a creeper del jardi, on es (s'ha acabat el modificador, o era d'una activacio anterior): es marceix i mor, sense
# deixar polvora. /kill: ni la cort de The King ho evita
particle minecraft:block{block_state: "minecraft:dead_bush"} ~ ~0.5 ~ 0.3 0.4 0.3 0 15
particle minecraft:poof ~ ~0.5 ~ 0.2 0.3 0.2 0.02 6
playsound minecraft:block.azalea_leaves.break hostile @a ~ ~ ~ 1 0.6
data merge entity @s {DeathLootTable: "minecraft:empty"}
kill @s
