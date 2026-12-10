# Three vexes (they fly through walls), unarmed: 1 heart a hit. After 20 s they start to waste away
summon minecraft:vex ~ ~1.5 ~ {life_ticks: 400, attributes: [{id: "minecraft:attack_damage", base: 2.0}]}
summon minecraft:vex ~ ~1.5 ~ {life_ticks: 400, attributes: [{id: "minecraft:attack_damage", base: 2.0}]}
summon minecraft:vex ~ ~1.5 ~ {life_ticks: 400, attributes: [{id: "minecraft:attack_damage", base: 2.0}]}
playsound minecraft:entity.evoker.prepare_summon hostile @a ~ ~ ~ 1 1
