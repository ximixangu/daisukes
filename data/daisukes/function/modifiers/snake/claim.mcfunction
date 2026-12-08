# As a playing player (sweep): their segments aren't orphans; and if they have more than their length, the old ones go
scoreboard players operation #me daisukes.sn = @s daisukes.sn_id
tag @e[type=minecraft:block_display,tag=daisukes.sn_orphan,predicate=daisukes:snake/mine] remove daisukes.sn_orphan
function daisukes:modifiers/snake/trim
