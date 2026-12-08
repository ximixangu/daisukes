# The roulette stops: the pointer lands on a block around a player and every block of that type will be lava
scoreboard players add #round daisukes.lava 1
function daisukes:modifiers/lava_roulette/pick
execute unless data storage daisukes:lava new run return run function daisukes:modifiers/lava_roulette/miss
data modify storage daisukes:lava curse set value {}
data modify storage daisukes:lava curse.a set from storage daisukes:lava new
data modify storage daisukes:lava curse.b set from storage daisukes:lava new

# From roll #double on, a second block (if there's no other around, only one burns)
scoreboard players set #two daisukes.lava 0
scoreboard players set #tries2 daisukes.lava 3
execute if score #round daisukes.lava >= #double daisukes.lava run function daisukes:modifiers/lava_roulette/second

# Names for the texts: "minecraft:stone" -> "stone" -> {"translate": "block.minecraft.stone"}
data modify storage daisukes:lava curse.na set string storage daisukes:lava curse.a 10
data modify storage daisukes:lava curse.nb set string storage daisukes:lava curse.b 10
function daisukes:modifiers/lava_roulette/announce with storage daisukes:lava curse
tag @a remove daisukes.lava_chosen

# Ta-daa! (G chord on trumpet; with two blocks, with bells)
execute as @a at @s run playsound minecraft:block.note_block.trumpet master @s ~ ~ ~ 0.9 1.059463
execute as @a at @s run playsound minecraft:block.note_block.trumpet master @s ~ ~ ~ 0.9 1.334840
execute as @a at @s run playsound minecraft:block.note_block.trumpet master @s ~ ~ ~ 0.9 1.587401
execute as @a at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.529732
execute if score #two daisukes.lava matches 1 as @a at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.8 1.059463
execute if score #two daisukes.lava matches 1 as @a at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.8 1.587401

# Whoever already stands on a chosen block feels it (sizzle); during the warning their feet smoke (warm)
data modify storage daisukes:lava curse.act set value "sizzle"
execute as @e[type=minecraft:player,gamemode=!spectator] at @s if predicate daisukes:on_ground unless predicate daisukes:lava_roulette/in_water run function daisukes:modifiers/lava_roulette/on_lava with storage daisukes:lava curse
data modify storage daisukes:lava curse.act set value "warm"

# Warning: 3 s (4 s on the first roll) while the blocks heat up
scoreboard players set #phase daisukes.lava 2
scoreboard players operation #t daisukes.lava = #warn daisukes.lava
execute if score #round daisukes.lava matches 1 run scoreboard players add #t daisukes.lava 20
bossbar set daisukes:lava style progress
execute store result bossbar daisukes:lava max run scoreboard players get #t daisukes.lava
execute store result bossbar daisukes:lava value run scoreboard players get #t daisukes.lava
