# Macro {seed}: the sprout's size (activate). With no AI it doesn't move, fall or explode on its own; with the fuse
# lit (flint and steel) it would make a radius-0 explosion, which doesn't hurt. Half a heart of health: one hit pulls
# it up. It doesn't drop gunpowder
$summon minecraft:creeper ~ ~ ~ {NoAI: true, PersistenceRequired: true, ExplosionRadius: 0b, DeathLootTable: "minecraft:empty", Health: 1.0f, Tags: ["daisukes.plant", "daisukes.plant_root", "daisukes.plant_new"], attributes: [{id: "minecraft:scale", base: $(seed)d}, {id: "minecraft:max_health", base: 1.0d}]}
