# A witch's splash potion lands on them: slowness III and weakness II for 30 s, poison and nausea for 15 s
summon minecraft:splash_potion ~ ~2.5 ~ {Item: {id: "minecraft:splash_potion", count: 1, components: {"minecraft:potion_contents": {custom_effects: [{id: "minecraft:slowness", amplifier: 2b, duration: 600}, {id: "minecraft:weakness", amplifier: 1b, duration: 600}, {id: "minecraft:poison", amplifier: 0b, duration: 300}, {id: "minecraft:nausea", amplifier: 0b, duration: 300}]}}}, Motion: [0.0, -0.4, 0.0]}
playsound minecraft:entity.witch.celebrate hostile @a ~ ~ ~ 1 1
