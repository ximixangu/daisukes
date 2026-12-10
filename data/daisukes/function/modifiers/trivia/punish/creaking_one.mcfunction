# As the player, somewhere behind them: a creaking there if it fits (3 blocks of air), or at the player's feet
execute if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air if block ~ ~2 ~ #minecraft:air run return run summon minecraft:creaking ~ ~ ~ {attributes: [{id: "minecraft:max_health", base: 20.0}], Health: 20.0f}
execute at @s run summon minecraft:creaking ~ ~ ~ {attributes: [{id: "minecraft:max_health", base: 20.0}], Health: 20.0f}
