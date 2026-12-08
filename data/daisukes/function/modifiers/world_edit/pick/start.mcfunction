# As a (non-spectator) player, where they are, when due: a new pair in two of the 6 cells next to theirs (4 sides, up
# and down). If the vault isn't loaded yet or there aren't enough good cells, try again in 1 s
scoreboard players set @s daisukes.we_t 20
execute in minecraft:overworld unless loaded 29998976 200 29998976 run return 0
execute in minecraft:overworld unless loaded 29999007 231 29999007 run return 0

# Player's cell: the bottom corner, at multiples of #size (#ox #oy #oz)
execute summon minecraft:marker run function daisukes:modifiers/world_edit/pick/here
scoreboard players operation #ox daisukes.we = #px daisukes.we
scoreboard players operation #ox daisukes.we /= #size daisukes.we
scoreboard players operation #ox daisukes.we *= #size daisukes.we
scoreboard players operation #oy daisukes.we = #py daisukes.we
scoreboard players operation #oy daisukes.we /= #size daisukes.we
scoreboard players operation #oy daisukes.we *= #size daisukes.we
scoreboard players operation #oz daisukes.we = #pz daisukes.we
scoreboard players operation #oz daisukes.we /= #size daisukes.we
scoreboard players operation #oz daisukes.we *= #size daisukes.we

# The 6 neighbors: each valid one leaves a candidate marker (pick/next)
scoreboard players operation #x daisukes.we = #ox daisukes.we
scoreboard players operation #x daisukes.we += #size daisukes.we
scoreboard players operation #y daisukes.we = #oy daisukes.we
scoreboard players operation #z daisukes.we = #oz daisukes.we
function daisukes:modifiers/world_edit/pick/next
scoreboard players operation #x daisukes.we = #ox daisukes.we
scoreboard players operation #x daisukes.we -= #size daisukes.we
scoreboard players operation #y daisukes.we = #oy daisukes.we
scoreboard players operation #z daisukes.we = #oz daisukes.we
function daisukes:modifiers/world_edit/pick/next
scoreboard players operation #x daisukes.we = #ox daisukes.we
scoreboard players operation #y daisukes.we = #oy daisukes.we
scoreboard players operation #y daisukes.we += #size daisukes.we
scoreboard players operation #z daisukes.we = #oz daisukes.we
function daisukes:modifiers/world_edit/pick/next
scoreboard players operation #x daisukes.we = #ox daisukes.we
scoreboard players operation #y daisukes.we = #oy daisukes.we
scoreboard players operation #y daisukes.we -= #size daisukes.we
scoreboard players operation #z daisukes.we = #oz daisukes.we
function daisukes:modifiers/world_edit/pick/next
scoreboard players operation #x daisukes.we = #ox daisukes.we
scoreboard players operation #y daisukes.we = #oy daisukes.we
scoreboard players operation #z daisukes.we = #oz daisukes.we
scoreboard players operation #z daisukes.we += #size daisukes.we
function daisukes:modifiers/world_edit/pick/next
scoreboard players operation #x daisukes.we = #ox daisukes.we
scoreboard players operation #y daisukes.we = #oy daisukes.we
scoreboard players operation #z daisukes.we = #oz daisukes.we
scoreboard players operation #z daisukes.we -= #size daisukes.we
function daisukes:modifiers/world_edit/pick/next

# With two or more, a pair (pick/pair); extra candidates go
execute store result score #c daisukes.we if entity @e[type=minecraft:marker,tag=daisukes.we_cand]
execute if score #c daisukes.we matches 2.. run function daisukes:modifiers/world_edit/pick/pair
kill @e[type=minecraft:marker,tag=daisukes.we_cand]
