# Dos zombis que no es cremen de dia durant 30 s
summon minecraft:zombie ~ ~ ~ {active_effects: [{id: "minecraft:fire_resistance", amplifier: 0b, duration: 600}]}
summon minecraft:zombie ~ ~ ~ {active_effects: [{id: "minecraft:fire_resistance", amplifier: 0b, duration: 600}]}
playsound minecraft:entity.zombie.ambient hostile @a ~ ~ ~ 1 1
