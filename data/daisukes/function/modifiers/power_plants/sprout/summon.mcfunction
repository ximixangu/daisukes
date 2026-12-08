# Macro {seed}: la mida del brot (activate). Sense IA no es mou, no cau i no pot esclatar sol; amb la metxa encesa
# (encenedor) faria un esclat de radi 0, que no fa mal. Mig cor de vida: un sol cop l'arrenca. No deixa polvora
$summon minecraft:creeper ~ ~ ~ {NoAI: true, PersistenceRequired: true, ExplosionRadius: 0b, DeathLootTable: "minecraft:empty", Health: 1.0f, Tags: ["daisukes.plant", "daisukes.plant_root", "daisukes.plant_new"], attributes: [{id: "minecraft:scale", base: $(seed)d}, {id: "minecraft:max_health", base: 1.0d}]}
