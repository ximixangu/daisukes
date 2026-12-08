# Macro {x, y, z}. As a player (#me): the newest segment of their tail, at square x y z (corner: with ".0", since with an
# integer the game would center it on the block). If they already had one there (they came back to a square they hadn't
# fully left), that one becomes the newest: never two of theirs in the same spot
scoreboard players add @s daisukes.sn_seq 1
scoreboard players operation #seq daisukes.sn = @s daisukes.sn_seq
$execute positioned $(x).0 $(y).0 $(z).0 as @e[type=minecraft:block_display,tag=daisukes.sn_seg,distance=..0.01,predicate=daisukes:snake/mine,limit=1] run return run function daisukes:modifiers/snake/seg/renew
$execute positioned $(x).0 $(y).0 $(z).0 summon minecraft:block_display run function daisukes:modifiers/snake/seg/new
