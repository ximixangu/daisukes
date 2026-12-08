# At the candidate spot's feet: 3 blocks of air (the creaking is 2.7 tall) and solid ground below.
# Invulnerable: hits don't reach it (no red flash or knockback); players' hits land on its hitbox (body).
# Resistance V, for creative players. Its NBT is never touched afterwards: the creaking has a "brain", and a data
# modify would reload it (losing its target every time)
execute unless block ~ ~ ~ #minecraft:air run return 0
execute unless block ~ ~1 ~ #minecraft:air run return 0
execute unless block ~ ~2 ~ #minecraft:air run return 0
execute if block ~ ~-1 ~ #minecraft:replaceable run return 0
summon minecraft:creaking ~ ~ ~ {Tags: ["daisukes.heart", "daisukes.heart_creaking", "daisukes.heart_new"], PersistenceRequired: 1b, Invulnerable: 1b, CanPickUpLoot: 0b, DeathLootTable: "minecraft:empty", Health: 1000f, attributes: [{id: "minecraft:max_health", base: 1000d}], active_effects: [{id: "minecraft:resistance", amplifier: 4b, duration: -1, show_particles: 0b, show_icon: 0b}]}
execute as @e[type=minecraft:creaking,tag=daisukes.heart_new] run function daisukes:modifiers/heartbound/fierce
particle minecraft:block_crumble{block_state: "minecraft:pale_oak_log"} ~ ~0.3 ~ 0.4 0.2 0.4 0 30 normal @a[distance=..48]
playsound minecraft:entity.creaking.spawn hostile @a ~ ~ ~ 1 1
scoreboard players set #ok daisukes.heart 1
