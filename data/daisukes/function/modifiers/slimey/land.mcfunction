# Com al jugador que acaba de tocar a terra d'una caiguda de #min o mes (slimey_cm centimetres, ja corregits per on_land
# segons el bloc): rebota cap amunt amb la velocitat amb que ha picat, i de costat conserva la que portava. Encara que
# ja hagi saltat o s'ajupi. #chain 1: era la baixada del seu rebot d'abans
scoreboard players set #chain daisukes.slimey 0
execute if entity @s[tag=daisukes.slimey_air] run scoreboard players set #chain daisukes.slimey 1
function daisukes:modifiers/slimey/chain_end
execute if entity @s[tag=daisukes.slimey_glide] run return 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {vehicle: {}}} run return 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_flying: true}}} run return 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_in_water: true}}} run return 0
execute if block ~ ~ ~ minecraft:lava run return 0
execute if block ~ ~ ~ #minecraft:climbable run return 0
# La ranura ja la fa servir una altra cosa: no pot rebotar
execute if items entity @s saddle * run return 0
scoreboard players operation #h daisukes.slimey = @s daisukes.slimey_cm
function daisukes:modifiers/slimey/math/impact
execute if score #vy daisukes.slimey matches ..0 run return 0
function daisukes:modifiers/slimey/math/side
function daisukes:modifiers/slimey/math/impulse
# La caiguda seguent sera la d'aquest rebot: la velocitat amb que surt, la que ara el servidor li envia (la calculada,
# arrodonida als nivells dels encanteris)
execute store result score @s daisukes.slimey_v run data get entity @s Motion[1] 100000
scoreboard players set @s daisukes.slimey_t 60
tag @s add daisukes.slimey_up
function daisukes:modifiers/slimey/fx
