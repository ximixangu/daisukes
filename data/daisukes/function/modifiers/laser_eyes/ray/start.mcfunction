# As a player: the beam leaves the eyes where they look and advances block by block until it hits a wall, a mob or a
# player, or reaches its range. #dist: how far it got (eighths of a block from the eyes). #kind: 0 nothing, 1 wall,
# 2 mob or player
scoreboard players set #dist daisukes.le 0
scoreboard players set #kind daisukes.le 0
# Sparkles along the beam for the other players (if any), every other block, and every tick for the others
execute store success score #specks daisukes.le if entity @a[tag=!daisukes.le_me]
scoreboard players operation #flip daisukes.le = #odd daisukes.le
execute anchored eyes positioned ^ ^ ^1 run function daisukes:modifiers/laser_eyes/ray/step

# Hits nothing within range: heats nothing
execute if score #kind daisukes.le matches 0 run scoreboard players set #tgt daisukes.le -1
execute if score #kind daisukes.le matches 0 run scoreboard players set #heat daisukes.le 0
