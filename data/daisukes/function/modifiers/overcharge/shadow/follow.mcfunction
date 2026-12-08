# As a rideable network mob, at its feet: its shadow goes there (if not found, a new one). The trader's llamas despawn
# with it without dying: when they have 2 ticks left (DespawnDelay), the shadow knows
scoreboard players operation #t daisukes.oc = @s daisukes.oc_id
scoreboard players set #dd daisukes.oc 100
execute if entity @s[type=minecraft:trader_llama] store result score #dd daisukes.oc run data get entity @s DespawnDelay
execute as @e[type=minecraft:marker,tag=daisukes.oc_shadow,distance=..16,predicate=daisukes:overcharge/is_t,limit=1] run return run function daisukes:modifiers/overcharge/shadow/seen
function daisukes:modifiers/overcharge/shadow/new
