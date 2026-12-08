# As a player (#me) who changed column. From the last square: #dx #dy #dz, absolute #ax #ay #az and sign #sx #sy #sz
# (1 or -1). #k: columns moved along the main axis (1 walking, more if very fast)
scoreboard players operation #dx daisukes.sn = #x daisukes.sn
scoreboard players operation #dx daisukes.sn -= @s daisukes.sn_x
scoreboard players operation #dy daisukes.sn = #y daisukes.sn
scoreboard players operation #dy daisukes.sn -= @s daisukes.sn_y
scoreboard players operation #dz daisukes.sn = #z daisukes.sn
scoreboard players operation #dz daisukes.sn -= @s daisukes.sn_z
scoreboard players set #sx daisukes.sn 1
scoreboard players set #sy daisukes.sn 1
scoreboard players set #sz daisukes.sn 1
execute if score #dx daisukes.sn matches ..-1 run scoreboard players set #sx daisukes.sn -1
execute if score #dy daisukes.sn matches ..-1 run scoreboard players set #sy daisukes.sn -1
execute if score #dz daisukes.sn matches ..-1 run scoreboard players set #sz daisukes.sn -1
scoreboard players operation #ax daisukes.sn = #dx daisukes.sn
scoreboard players operation #ax daisukes.sn *= #sx daisukes.sn
scoreboard players operation #ay daisukes.sn = #dy daisukes.sn
scoreboard players operation #ay daisukes.sn *= #sy daisukes.sn
scoreboard players operation #az daisukes.sn = #dz daisukes.sn
scoreboard players operation #az daisukes.sn *= #sz daisukes.sn
scoreboard players operation #k daisukes.sn = #ax daisukes.sn
scoreboard players operation #k daisukes.sn > #az daisukes.sn

# Too far from one tick to the next: they teleported. Start here with no segment; the tail stays where it was and
# shortens as new ones come out
execute if score #k daisukes.sn > #fill daisukes.sn run return run function daisukes:modifiers/snake/here

# A segment on the square they leave and, if they crossed more than one column in a tick, one on each column between
scoreboard players operation #k2 daisukes.sn = #k daisukes.sn
scoreboard players operation #k2 daisukes.sn *= #2 daisukes.sn
scoreboard players set #i daisukes.sn 0
function daisukes:modifiers/snake/step
function daisukes:modifiers/snake/here

# If the tail is already at its length, the oldest segments disappear
function daisukes:modifiers/snake/trim
