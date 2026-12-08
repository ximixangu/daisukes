# As a crown on the head of the King's killer, every tick: follows them (also across worlds) 2 blocks above the eyes
# (with the bobbing, about 2 blocks above the head). That high they only see it looking up: not even jumping, since the
# crown arrives a couple of ticks late, does it come down to their eyes
tag @e[tag=daisukes.king_dest] remove daisukes.king_dest
scoreboard players operation #cid daisukes.king_id = @s daisukes.king_id
execute as @e[type=minecraft:player,tag=daisukes.king_wearer,gamemode=!spectator] if score @s daisukes.king_id = #cid daisukes.king_id run tag @s add daisukes.king_dest

# They died, left the server or turned spectator: the crown drops where it is
execute unless entity @e[tag=daisukes.king_dest] run return run function daisukes:modifiers/king/crown/drop

execute at @e[tag=daisukes.king_dest,limit=1] anchored eyes positioned ^ ^ ^ run tp @s ~ ~2 ~
tag @e[tag=daisukes.king_dest] remove daisukes.king_dest
