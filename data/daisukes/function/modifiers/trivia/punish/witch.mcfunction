# Una pocio llancadissa li cau al damunt: lentitud i debilitat
summon minecraft:splash_potion ~ ~2.5 ~ {Item: {id: "minecraft:splash_potion", count: 1, components: {"minecraft:potion_contents": {custom_effects: [{id: "minecraft:slowness", amplifier: 1b, duration: 300}, {id: "minecraft:weakness", amplifier: 0b, duration: 300}]}}}, Motion: [0.0, -0.4, 0.0]}
playsound minecraft:entity.witch.celebrate hostile @a ~ ~ ~ 1 1
