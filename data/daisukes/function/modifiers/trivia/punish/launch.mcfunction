# A breeze's wind charge: 3 hearts and, if they're on the ground, a blast that throws them high up; then slow falling
# for 10 s, so the landing doesn't hurt. In the air (the charge would go off far below): levitation for 2 s instead.
# The charge does what any would: it breaks nothing, but it can flip a lever or a door next to them
function daisukes:modifiers/trivia/hurt {n: 6, type: "minecraft:wind_charge"}
effect give @s minecraft:slow_falling 10 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true}}} run return run summon minecraft:wind_charge ~ ~0.2 ~ {Motion: [0.0, -1.0, 0.0]}
effect give @s minecraft:levitation 2 1
playsound minecraft:entity.breeze.shoot hostile @a ~ ~ ~ 1 1
