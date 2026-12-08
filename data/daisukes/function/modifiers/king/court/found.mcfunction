# As a player, every second. If no crown is within 48 blocks and there are monsters near (24 blocks to each side, 8 up
# and down), a random one is picked and a crown descends from the sky.
# Not those carrying another monster (spider jockey, ravager with riders...): the crown would end up in the rider, who
# may be King itself. Not burning ones either: the sun would take it right away.
# (@e no longer picks dying ones)
execute if entity @e[type=minecraft:text_display,tag=daisukes.king_crown,distance=..48] run return 0
execute positioned ~-24 ~-8 ~-24 run tag @e[type=#daisukes:king/court,dx=48,dy=16,dz=48,tag=!daisukes.king,tag=!daisukes.king_heir,tag=!daisukes.king_reject,predicate=!daisukes:king/carrier,predicate=!daisukes:king/burning,sort=random,limit=1] add daisukes.king_pick
execute unless entity @e[tag=daisukes.king_pick] run return 0

scoreboard players add #ids daisukes.king 1
scoreboard players operation #cid daisukes.king_id = #ids daisukes.king
execute as @e[tag=daisukes.king_pick] at @s run function daisukes:modifiers/king/court/descend
