# Una carrega de vent als peus l'enlaira (com la d'una brisa) i baixa poc a poc, sense mal. Si no es a terra (la
# carrega aniria a petar lluny), levitacio. La carrega fa el que faria qualsevol: no trenca res, pero pot moure una
# palanca o una porta del costat
effect give @s minecraft:slow_falling 8 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true}}} run return run summon minecraft:wind_charge ~ ~0.2 ~ {Motion: [0.0, -1.0, 0.0]}
effect give @s minecraft:levitation 2 1
playsound minecraft:entity.breeze.shoot hostile @a ~ ~ ~ 1 1
