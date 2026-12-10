# As the player, somewhere behind them: a pillager there if it fits (2 blocks of air), or at the player's feet
execute if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air run return run summon minecraft:pillager ~ ~ ~ {equipment: {mainhand: {id: "minecraft:crossbow", count: 1}}}
execute at @s run summon minecraft:pillager ~ ~ ~ {equipment: {mainhand: {id: "minecraft:crossbow", count: 1}}}
