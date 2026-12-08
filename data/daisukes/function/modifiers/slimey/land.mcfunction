# As a player who just landed from a fall of #min or more (slimey_cm centimeters, already corrected by on_land for the
# block): bounces up with the speed they hit with, and keeps their sideways speed. Even if they already jumped or are
# sneaking. #chain 1: it was the descent of their previous bounce
scoreboard players set #chain daisukes.slimey 0
execute if entity @s[tag=daisukes.slimey_air] run scoreboard players set #chain daisukes.slimey 1
function daisukes:modifiers/slimey/chain_end
execute if entity @s[tag=daisukes.slimey_glide] run return 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {vehicle: {}}} run return 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_flying: true}}} run return 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_in_water: true}}} run return 0
execute if block ~ ~ ~ minecraft:lava run return 0
execute if block ~ ~ ~ #minecraft:climbable run return 0
# The slot is used by something else: they can't bounce
execute if items entity @s saddle * run return 0
scoreboard players operation #h daisukes.slimey = @s daisukes.slimey_cm
function daisukes:modifiers/slimey/math/impact
execute if score #vy daisukes.slimey matches ..0 run return 0
function daisukes:modifiers/slimey/math/side
function daisukes:modifiers/slimey/math/impulse
# The next fall will be this bounce's: the speed they leave with, the one the server sends now (the computed one,
# rounded to the enchantment levels)
execute store result score @s daisukes.slimey_v run data get entity @s Motion[1] 100000
scoreboard players set @s daisukes.slimey_t 60
tag @s add daisukes.slimey_up
function daisukes:modifiers/slimey/fx
